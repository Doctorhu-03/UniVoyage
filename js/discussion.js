/* 
Page built by Lince Ketchate (261183147)

AI USAGE:
Lines 11, 30-60 were generated using Claude AI. Prompt: "I want to make this page only accessible when a user is connected. 
What would the PHP and JS look like for such a constraint?"

Lines 147-177 were generated using Claude AI. Prompt: "How do I update the "Tag universities" tag when selecting? I want it to
change as a click and unclick different values"*/

(function () {
  'use strict';

  const API_URL = 'php/discussion_post.php';
  const LOGIN_URL = 'Registration.html'; // If a user accesses this page without being logged in, they get redirected 
  const avatarEl = document.getElementById('avatar');

  const form = document.getElementById('post-form');
  const input = document.getElementById('post-text');
  const submitBtn = form.querySelector('.post-button');
  const errorEl = document.getElementById('post-error');
  const list = document.getElementById('post-list');
  const tagPicker = document.getElementById('tag-picker');
  const tagSummary = document.getElementById('tag-summary');
  const tagOptions = document.getElementById('tag-options');
  const filterList = document.getElementById('filter-list');
  const clearBtn = document.getElementById('clear-filters');

  let universities = [];
  let posts = [];
  let pickerBuilt = false;
  const openReplyForms = new Set();
  const activeFilters = new Set();
  let pendingDelete = null; // ID of a post awaiting delete confirmation

  /* ---------- server communication ---------- */
  async function api(action, body) {
    const headers = { 'X-Requested-With': 'fetch' };
    const options = { credentials: 'same-origin', headers: headers };
    if (body !== undefined) {
      options.method = 'POST';
      headers['Content-Type'] = 'application/json';
      options.body = JSON.stringify(body);
    }

    let res;
    try {
      res = await fetch(API_URL + '?action=' + action, options);
    } catch (e) {
      throw new Error('Could not reach the server. Check your connection and try again.');
    }

    if (res.status === 401) {
      window.location.href = LOGIN_URL;
      throw new Error('Please log in to use the discussion board.');
    }

    let data = {};
    try {
      data = await res.json();
    } catch (e) {
      /* non-JSON response */
    }
    if (!res.ok) throw new Error(data.error || 'Something went wrong. Please try again.');
    return data;
  }

  // Send a change, then reload the feed so everything matches the database
  async function run(action, body) {
    let result;
    try {
      showError('');
      result = await api(action, body);
    } catch (err) {
      showError(err.message);
      return null;
    }
    try {
      await refresh();
    } catch (err) {
      showError(err.message);
    }
    return result;
  }

  async function refresh() {
    const data = await api('list');
    posts = data.posts;
    universities = data.universities;
    avatarEl.textContent = initials(data.me);
    if (!pickerBuilt) {
      buildTagPicker();
      pickerBuilt = true;
    }
    renderAll();
  }


//Generate the avatar for each post. Function taken from Antony Hu (profile.html)
  function initials(name) {
    if (!name) return "?";

    const words = name.split(" ");
    let result = "";
    let lettersAdded = 0;

    for (let i = 0; i < words.length; i++) {
        if (words[i] !== "") {
            result += words[i][0].toUpperCase();
            lettersAdded++;
            if (lettersAdded === 2) break;
        }
    }

    return result || "?";
}

//Format the time at which posts were uploaded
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

  
  function buildTagPicker() {
    universities.forEach((name) => {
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

  //Update number displayed when tagging (before a post is submitted)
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

  
  function renderSidebar() {
    filterList.replaceChildren();
    universities.forEach((name) => {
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

  
  function renderMeta(author, ts) {
    const wrap = el('div', 'post-header');
    const avatar = el('div', 'profile-picture', initials(author));
    avatar.setAttribute('aria-hidden', 'true');
    const meta = el('div', 'post-meta');
    meta.appendChild(el('span', 'post-author', author));
    meta.appendChild(el('span', 'post-time', timeAgo(ts)));
    wrap.append(avatar, meta);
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

    actions.append(like, reply);

    if (post.mine) {
      const confirming = pendingDelete === post.id; //Must click twice to delete a post
      const del = el(
        'button',
        'action-btn delete-btn' + (confirming ? ' is-confirming' : ''),
        confirming ? 'Click again to delete' : 'Delete'
      );
      del.type = 'button';
      del.dataset.action = 'delete';
      actions.appendChild(del);
    }
    article.appendChild(actions);

    if (post.replies.length) {
      const ul = el('ul', 'replies');
      post.replies.forEach((r) => {
        const li = el('li', 'reply');
        li.dataset.replyId = r.id;
        li.appendChild(renderMeta(r.author, r.createdAt));
        li.appendChild(el('p', 'post-text', r.text));
        if (r.mine) {
          const rdel = el('button', 'action-btn delete-btn', 'Delete');
          rdel.type = 'button';
          rdel.dataset.action = 'delete-reply';
          li.appendChild(rdel);
        }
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
      list.appendChild(el('p', 'empty-state', 'No posts yet. Start the discussion!'));
      return;
    }

    // A post shows if it has any of the selected tags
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

  
  form.addEventListener('submit', async (e) => {
    e.preventDefault();
    const text = input.value.trim();
    if (!text) {
      showError('Write something before posting.');
      input.focus();
      return;
    }
    submitBtn.disabled = true;
    const result = await run('create_post', { text: text, tags: pickedTags() });
    submitBtn.disabled = false;
    if (result) {
      input.value = '';
      tagOptions.querySelectorAll('input:checked').forEach((b) => (b.checked = false));
      updateTagSummary();
      tagPicker.open = false;
    }
  });

  input.addEventListener('input', () => showError(''));

  /* ---------- Posts and Replies ---------- */
  list.addEventListener('click', (e) => {
    const btn = e.target.closest('button[data-action]');
    if (!btn) return;
    const articleEl = btn.closest('.post');
    const post = posts.find((p) => String(p.id) === articleEl.dataset.id);
    if (!post) return;

    switch (btn.dataset.action) {
      case 'like':
        run('toggle_like', { post_id: post.id });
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
          pendingDelete = null;
          openReplyForms.delete(post.id);
          run('delete_post', { post_id: post.id });
        } else {
          pendingDelete = post.id;
          renderAll();
        }
        break;

      case 'delete-reply':
        run('delete_reply', { reply_id: Number(btn.closest('.reply').dataset.replyId) });
        break;
    }
  });

  list.addEventListener('submit', async (e) => {
    if (!e.target.matches('.reply-form')) return;
    e.preventDefault();
    const articleEl = e.target.closest('.post');
    const post = posts.find((p) => String(p.id) === articleEl.dataset.id);
    const field = e.target.querySelector('input');
    const button = e.target.querySelector('button');
    const text = field.value.trim();
    if (!post || !text) {
      field.focus();
      return;
    }
    button.disabled = true;
    openReplyForms.add(post.id);
    const result = await run('create_reply', { post_id: post.id, text: text });
    button.disabled = false;
    if (result) {
      const again = list.querySelector('[data-id="' + post.id + '"] .reply-form input');
      if (again) again.focus();
    }
  });

  // Clicking anywhere other than a delete button cancels a pending delete
  document.addEventListener('click', (e) => {
    if (pendingDelete && !e.target.closest('.delete-btn')) {
      pendingDelete = null;
      renderAll();
    }
  });

  
  list.appendChild(el('p', 'empty-state', 'Loading posts…'));
  refresh().catch((err) => {
    list.replaceChildren(el('p', 'empty-state', 'Could not load posts.'));
    showError(err.message);
  });
})();