const resource = typeof GetParentResourceName === 'function' ? GetParentResourceName() : 'reluctant-elevators';
const panel = document.getElementById('panel');
const keys = document.getElementById('keys');
const track = document.getElementById('track');
const thumb = document.getElementById('thumb');
const sound = document.getElementById('sound');
const el = {
    arrow: document.getElementById('arrow'),
    floor: document.getElementById('floor'),
    caption: document.getElementById('caption'),
    label: document.getElementById('label'),
    desc: document.getElementById('desc'),
};

let state = null;
let locked = false;
let hideTimer = null;

const post = (name, data = {}) => fetch(`https://${resource}/${name}`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(data)
}).catch(() => {});

const moveThumb = (index) => {
    const count = state.floors.length;
    const height = track.clientHeight;
    const size = Math.max(24, height / count);
    const top = count > 1 ? ((index - 1) / (count - 1)) * (height - size) : 0;
    thumb.style.height = `${size}px`;
    thumb.style.top = `${top}px`;
};

const show = (index, caption, arrow = '') => {
    const floor = state.floors[index - 1];
    el.arrow.textContent = arrow;
    el.arrow.className = arrow ? 'moving' : '';
    el.floor.textContent = floor ? floor.button : '-';
    el.caption.textContent = caption;
    el.label.textContent = floor ? floor.label : '';
    el.desc.textContent = (floor && floor.description) || '';
};

const hide = () => {
    if (!panel.classList.contains('open')) return;
    panel.classList.remove('open');
    panel.classList.add('closing');
    clearTimeout(hideTimer);
    hideTimer = setTimeout(() => panel.classList.remove('closing'), 220);
};

const close = () => {
    if (!panel.classList.contains('open') || locked) return;
    hide();
    post('close');
};

const select = (index, key) => {
    if (locked) return;
    locked = true;
    key.classList.add('selected');
    show(index, 'Going to', index < state.current ? '▲' : '▼');
    moveThumb(index);

    setTimeout(() => {
        hide();
        post('select', { floor: index });
    }, 650);
};

const open = (data) => {
    state = data;
    locked = false;
    clearTimeout(hideTimer);
    document.getElementById('title').textContent = data.title;
    keys.innerHTML = '';

    data.floors.forEach((floor, i) => {
        const index = i + 1;
        const here = index === data.current;

        const key = document.createElement('button');
        key.className = here ? 'key here' : 'key';
        key.textContent = floor.button;

        key.addEventListener('mouseenter', () => {
            if (!locked) show(index, here ? data.currentText : 'Select floor');
        });
        key.addEventListener('mouseleave', () => {
            if (!locked) show(state.current, data.currentText);
        });
        if (!here) key.addEventListener('click', () => select(index, key));

        keys.appendChild(key);
    });

    show(data.current, data.currentText);
    panel.classList.remove('closing');
    panel.classList.add('open');

    thumb.style.transition = 'none';
    requestAnimationFrame(() => {
        moveThumb(data.current);
        requestAnimationFrame(() => { thumb.style.transition = ''; });
    });
};

window.addEventListener('message', ({ data }) => {
    if (data.action === 'open') open(data);
    else if (data.action === 'close') hide();
    else if (data.action === 'sound') {
        sound.volume = data.volume ?? 0.4;
        sound.currentTime = 0;
        sound.play().catch(() => {});
    }
});

document.getElementById('close').addEventListener('click', close);
document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape' || e.key === 'Backspace') close();
});
