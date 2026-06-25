import './style.css';
import { setNavigationBarTitle } from '@cherish/miniapp-sdk';

// Initialize SDK
setNavigationBarTitle('我的徽章');

const badges = [
  { id: 1, icon: '🏆', name: 'First Win', desc: 'Achieved your first victory in the app.' },
  { id: 2, icon: '🚀', name: 'Early Bird', desc: 'Joined during the beta phase.' },
  { id: 3, icon: '💎', name: 'Premium', desc: 'Upgraded to premium membership.' },
  { id: 4, icon: '🔥', name: 'On Fire', desc: 'Logged in for 7 consecutive days.' },
  { id: 5, icon: '🌟', name: 'Superstar', desc: 'Received 100 likes on your profile.' },
  { id: 6, icon: '🛡️', name: 'Guardian', desc: 'Reported a bug successfully.' },
  { id: 7, icon: '🎯', name: 'Sharpshooter', desc: 'Completed all daily tasks flawlessly.' },
  { id: 8, icon: '👑', name: 'King', desc: 'Topped the leaderboard.' },
  { id: 9, icon: '🎉', name: 'OTA Updated!', desc: 'This app was seamlessly updated hot over-the-air!' },
];

document.querySelector<HTMLDivElement>('#app')!.innerHTML = `
  <div style="text-align: center; margin-bottom: 20px; color: #bbdefb; font-size: 14px; font-weight: bold;">
    💎 Mini-App v1.0.2 (Ultimate OTA Update - BLUE THEME)
  </div>
  <div class="badge-grid" id="grid">
    ${badges.map(b => `
      <div class="badge-card" data-id="${b.id}">
        <div class="badge-icon" id="icon-${b.id}">${b.icon}</div>
        <div class="badge-name">${b.name}</div>
      </div>
    `).join('')}
  </div>

  <div class="detail-view" id="detailView">
    <button class="close-btn" id="closeBtn">✕</button>
    <div class="detail-icon" id="detailIcon"></div>
    <div class="detail-title" id="detailTitle"></div>
    <div class="detail-desc" id="detailDesc"></div>
  </div>
`;

const grid = document.getElementById('grid')!;
const detailView = document.getElementById('detailView')!;
const closeBtn = document.getElementById('closeBtn')!;
const detailIcon = document.getElementById('detailIcon')!;
const detailTitle = document.getElementById('detailTitle')!;
const detailDesc = document.getElementById('detailDesc')!;

let currentActiveId: number | null = null;

grid.addEventListener('click', (e) => {
  const card = (e.target as HTMLElement).closest('.badge-card') as HTMLElement;
  if (!card) return;

  const id = parseInt(card.dataset.id!);
  const badge = badges.find(b => b.id === id)!;
  currentActiveId = id;

  const sourceIcon = document.getElementById(`icon-${id}`)!;

  // 1. First: Get initial state of the source icon
  const firstRect = sourceIcon.getBoundingClientRect();

  // Show the detail view to calculate the Last state
  showDetail(badge);
  detailView.classList.add('animating'); // use 'animating' class to keep it transparent initially
  detailIcon.style.opacity = '0'; // hide real target initially

  // 2. Last: Get final state of the target icon
  requestAnimationFrame(() => {
    const lastRect = detailIcon.getBoundingClientRect();

    // 3. Invert: Calculate differences
    const deltaX = firstRect.left - lastRect.left;
    const deltaY = firstRect.top - lastRect.top;
    const scaleW = firstRect.width / lastRect.width;
    const scaleH = firstRect.height / lastRect.height;

    // Apply the inverted transform to the target to make it look like the source
    detailIcon.style.transform = `translate(${deltaX}px, ${deltaY}px) scale(${scaleW}, ${scaleH})`;
    detailIcon.style.transition = 'none';
    detailIcon.style.opacity = '1';

    // *** CRITICAL: Force DOM Reflow so the browser actually applies the inverted transform ***
    detailIcon.getBoundingClientRect();

    // Hide original icon to prevent ghosting
    sourceIcon.style.opacity = '0';

    // 4. Play: Animate to natural state
    requestAnimationFrame(() => {
      detailIcon.style.transition = 'transform 0.4s cubic-bezier(0.4, 0, 0.2, 1)';
      detailIcon.style.transform = 'translate(0px, 0px) scale(1, 1)';
      detailView.classList.remove('animating');
      detailView.classList.add('active'); // start fade in for background
    });
  });
});

closeBtn.addEventListener('click', () => {
  if (!currentActiveId) return;

  const sourceIcon = document.getElementById(`icon-${currentActiveId}`)!;

  const firstRect = detailIcon.getBoundingClientRect();
  const lastRect = sourceIcon.getBoundingClientRect();

  const deltaX = lastRect.left - firstRect.left;
  const deltaY = lastRect.top - firstRect.top;
  const scaleW = lastRect.width / firstRect.width;
  const scaleH = lastRect.height / firstRect.height;

  // Animate the detailIcon back to the grid position
  detailIcon.style.transition = 'transform 0.4s cubic-bezier(0.4, 0, 0.2, 1), opacity 0.4s cubic-bezier(0.4, 0, 0.2, 1)';
  detailIcon.style.transform = `translate(${deltaX}px, ${deltaY}px) scale(${scaleW}, ${scaleH})`;
  detailView.classList.remove('active');

  setTimeout(() => {
    hideDetail();
    detailIcon.style.transition = 'none';
    detailIcon.style.transform = '';
    sourceIcon.style.opacity = '1'; // Show original grid icon again
    currentActiveId = null;
  }, 400); // Wait for animation to finish
});

function showDetail(badge: any) {
  detailIcon.innerText = badge.icon;
  detailTitle.innerText = badge.name;
  detailDesc.innerText = badge.desc;
  detailView.classList.add('active');
}

function hideDetail() {
  detailView.classList.remove('active');
}
