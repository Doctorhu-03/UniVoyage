(function () {
    'use strict';
  
    /* ---------- EDIT THIS LIST to match the universities on UniVoyage ---------- */
    const UNIVERSITIES = [
      'University of Toronto',
      'McGill University',
      'University of Strasbourg',
      'University of Leeds',
      'Nanyang Technological University',
      'University of Melbourne',
      'Waseda University',
      'Technical University of Denmark',
      'National University of Singapore',
      'Tsinghua University'
    ];
  
    const STORAGE_KEY = 'univoyage_posts';
    const AUTHOR = 'You';
    const AVATAR = 'media/post.jpg';
  
    const form = document.getElementById('post-form');
    const input = document.getElementById('post-text');
    const errorEl = document.getElementById('post-error');
    const list = document.getElementById('post-list');
    const tagPicker = document.getElementById('tag-picker');
    const tagSummary = document.getElementById('tag-summary');
    const tagOptions = document.getElementById('tag-options');
    const filterList = document.getElementById('filter-list');
    const clearBtn = document.getElementById('clear-filters');
  
    let posts = load();
    const openReplyForms = new Set();
    const activeFilters = new Set();
    let pendingDelete = null; // id of the post awaiting delete confirmation
  
    /* ---------- storage ---------- */
    function load() {
      try {
        const data = JSON.parse(localStorage.getItem(STORAGE_KEY));
        return Array.isArray(data) ? data : [];
      } catch (e) {
        return [];
      }
    }
  
    function save() {
      try {
        localStorage.setItem(STORAGE_KEY, JSON.stringify(posts));
      } catch (e) {
        showError('Could not save your post. Your browser storage may be full or blocked.');
      }
    }
  
    /* ---------- helpers ---------- */
    function newId() {
      return Date.now().toString(36) + Math.random().toString(36).slice(2, 7);
    }
  
    function timeAgo(ts) {
      const s = Math.floor((Date.now() - ts) / 1000);
      if (s < 60) return 'just now';
      const m = Math.floor(s / 60);
      if (m < 60) return m + ' min ago';
      const h = Math.floor(m / 60);
      if (h < 24) return h + ' hr ago';
      const d = Math.floor(h / 24);
      if (d < 7) return d + (d === 1 ? ' day ago' : ' days ago');
      return new Date(ts).toLocaleDateString();
    }
  
    function showError(msg) {
      errorEl.textContent = msg;
      errorEl.hidden = !msg;
    }
  
    function el(tag, className, text) {
      const node = document.createElement(tag);
      if (className) node.className = className;
      if (text !== undefined) node.textContent = text;
      return node;
    }
  
    function tagsOf(post) {
      return Array.isArray(post.tags) ? post.tags : [];
    }
  
    /* ---------- tag picker (post box) ---------- */
    function buildTagPicker() {
      UNIVERSITIES.forEach((name) => {
        const label = el('label', 'tag-option');
        const box = el('input');
        box.type = 'checkbox';
        box.name = 'tag';
        box.value = name;
        label.append(box, el('span', '', name));
        tagOptions.appendChild(label);
      });
    }
  
    function pickedTags() {
      return Array.from(tagOptions.querySelectorAll('input:checked')).map((b) => b.value);
    }
  
    function updateTagSummary() {
      const n = pickedTags().length;
      tagSummary.textContent = n ? 'Tags (' + n + ')' : 'Tag universities';
    }
  
    tagOptions.addEventListener('change', updateTagSummary);
  
    document.addEventListener('click', (e) => {
      if (!tagPicker.contains(e.target)) tagPicker.open = false;
    });
    document.addEventListener('keydown', (e) => {
      if (e.key === 'Escape' && tagPicker.open) {
        tagPicker.open = false;
        tagSummary.focus();
      }
    });
  
    /* ---------- sidebar filter ---------- */
    function renderSidebar() {
      filterList.replaceChildren();
      UNIVERSITIES.forEach((name) => {
        const count = posts.filter((p) => tagsOf(p).includes(name)).length;
        const li = el('li');
        const label = el('label', 'filter-option');
        const box = el('input');
        box.type = 'checkbox';
        box.value = name;
        box.checked = activeFilters.has(name);
        label.append(box, el('span', 'filter-name', name), el('span', 'filter-count', String(count)));
        li.appendChild(label);
        filterList.appendChild(li);
      });
      clearBtn.hidden = activeFilters.size === 0;
    }
  
    filterList.addEventListener('change', (e) => {
      const box = e.target;
      if (box.checked) activeFilters.add(box.value);
      else activeFilters.delete(box.value);
      renderAll();
    });
  
    clearBtn.addEventListener('click', () => {
      activeFilters.clear();
      renderAll();
    });
  
    /* ---------- rendering posts ---------- */
    function renderMeta(author, ts) {
      const wrap = el('div', 'post-header');
      const img = el('img', 'profile-picture');
      img.src = AVATAR;
      img.alt = '';
      const meta = el('div', 'post-meta');
      meta.appendChild(el('span', 'post-author', author));
      meta.appendChild(el('span', 'post-time', timeAgo(ts)));
      wrap.append(img, meta);
      return wrap;
    }
  
    function renderPost(post) {
      const article = el('article', 'post');
      article.dataset.id = post.id;
  
      article.appendChild(renderMeta(post.author, post.createdAt));
      article.appendChild(el('p', 'post-text', post.text));
  
      const tags = tagsOf(post);
      if (tags.length) {
        const tagRow = el('div', 'post-tags');
        tags.forEach((t) => {
          const chip = el('button', 'tag-chip' + (activeFilters.has(t) ? ' is-active' : ''), t);
          chip.type = 'button';
          chip.dataset.action = 'filter-tag';
          chip.dataset.tag = t;
          chip.setAttribute('aria-pressed', String(activeFilters.has(t)));
          chip.title = 'Filter by ' + t;
          tagRow.appendChild(chip);
        });
        article.appendChild(tagRow);
      }
  
      const actions = el('div', 'post-actions');
  
      const like = el('button', 'action-btn like-btn' + (post.liked ? ' is-liked' : ''));
      like.type = 'button';
      like.dataset.action = 'like';
      like.setAttribute('aria-pressed', String(!!post.liked));
      like.textContent = (post.liked ? '♥ ' : '♡ ') + post.likes;
  
      const reply = el('button', 'action-btn', 'Reply (' + post.replies.length + ')');
      reply.type = 'button';
      reply.dataset.action = 'toggle-reply';
  
      const confirming = pendingDelete === post.id;
      const del = el(
        'button',
        'action-btn delete-btn' + (confirming ? ' is-confirming' : ''),
        confirming ? 'Click again to delete' : 'Delete'
      );
      del.type = 'button';
      del.dataset.action = 'delete';
  
      actions.append(like, reply, del);
      article.appendChild(actions);
  
      if (post.replies.length) {
        const ul = el('ul', 'replies');
        post.replies.forEach((r) => {
          const li = el('li', 'reply');
          li.dataset.replyId = r.id;
          li.appendChild(renderMeta(r.author, r.createdAt));
          li.appendChild(el('p', 'post-text', r.text));
          const rdel = el('button', 'action-btn delete-btn', 'Delete');
          rdel.type = 'button';
          rdel.dataset.action = 'delete-reply';
          li.appendChild(rdel);
          ul.appendChild(li);
        });
        article.appendChild(ul);
      }
  
      const rf = el('form', 'reply-form');
      rf.noValidate = true;
      rf.hidden = !openReplyForms.has(post.id);
      const ri = el('input');
      ri.type = 'text';
      ri.placeholder = 'Write a reply';
      ri.maxLength = 500;
      ri.autocomplete = 'off';
      ri.setAttribute('aria-label', 'Write a reply');
      const rb = el('button', 'reply-submit', 'Reply');
      rb.type = 'submit';
      rf.append(ri, rb);
      article.appendChild(rf);
  
      return article;
    }
  
    function renderPosts() {
      list.replaceChildren();
      if (!posts.length) {
        list.appendChild(el('p', 'empty-state', 'No posts yet. Start the first discussion above.'));
        return;
      }
      // A post shows if it has ANY of the selected tags
      const visible = activeFilters.size
        ? posts.filter((p) => tagsOf(p).some((t) => activeFilters.has(t)))
        : posts;
      if (!visible.length) {
        list.appendChild(el('p', 'empty-state', 'No posts match the selected universities.'));
        return;
      }
      visible.forEach((p) => list.appendChild(renderPost(p)));
    }
  
    function renderAll() {
      renderSidebar();
      renderPosts();
    }
  
    /* ---------- new post ---------- */
    form.addEventListener('submit', (e) => {
      e.preventDefault();
      const text = input.value.trim();
      if (!text) {
        showError('Write something before posting.');
        input.focus();
        return;
      }
      showError('');
      posts.unshift({
        id: newId(),
        author: AUTHOR,
        text: text,
        tags: pickedTags(),
        createdAt: Date.now(),
        likes: 0,
        liked: false,
        replies: []
      });
      save();
      input.value = '';
      tagOptions.querySelectorAll('input:checked').forEach((b) => (b.checked = false));
      updateTagSummary();
      tagPicker.open = false;
      renderAll();
    });
  
    input.addEventListener('input', () => showError(''));
  
    /* ---------- actions on posts and replies ---------- */
    list.addEventListener('click', (e) => {
      const btn = e.target.closest('button[data-action]');
      if (!btn) return;
      const articleEl = btn.closest('.post');
      const post = posts.find((p) => p.id === articleEl.dataset.id);
      if (!post) return;
  
      switch (btn.dataset.action) {
        case 'like':
          post.liked = !post.liked;
          post.likes += post.liked ? 1 : -1;
          save();
          renderAll();
          break;
  
        case 'filter-tag': {
          const t = btn.dataset.tag;
          if (activeFilters.has(t)) activeFilters.delete(t);
          else activeFilters.add(t);
          renderAll();
          break;
        }
  
        case 'toggle-reply': {
          const rf = articleEl.querySelector('.reply-form');
          rf.hidden = !rf.hidden;
          if (rf.hidden) openReplyForms.delete(post.id);
          else {
            openReplyForms.add(post.id);
            rf.querySelector('input').focus();
          }
          break;
        }
  
        case 'delete':
          if (pendingDelete === post.id) {
            posts = posts.filter((p) => p.id !== post.id);
            openReplyForms.delete(post.id);
            pendingDelete = null;
            save();
          } else {
            pendingDelete = post.id;
          }
          renderAll();
          break;
  
        case 'delete-reply': {
          const replyId = btn.closest('.reply').dataset.replyId;
          post.replies = post.replies.filter((r) => r.id !== replyId);
          save();
          renderAll();
          break;
        }
      }
    });
  
    list.addEventListener('submit', (e) => {
      if (!e.target.matches('.reply-form')) return;
      e.preventDefault();
      const articleEl = e.target.closest('.post');
      const post = posts.find((p) => p.id === articleEl.dataset.id);
      const field = e.target.querySelector('input');
      const text = field.value.trim();
      if (!post || !text) {
        field.focus();
        return;
      }
      post.replies.push({ id: newId(), author: AUTHOR, text: text, createdAt: Date.now() });
      openReplyForms.add(post.id);
      save();
      renderAll();
      const again = list.querySelector('[data-id="' + post.id + '"] .reply-form input');
      if (again) again.focus();
    });
  
    // Clicking anywhere other than a delete button cancels a pending delete
    document.addEventListener('click', (e) => {
      if (pendingDelete && !e.target.closest('.delete-btn')) {
        pendingDelete = null;
        renderAll();
      }
    });
  
    buildTagPicker();
    renderAll();
  })();