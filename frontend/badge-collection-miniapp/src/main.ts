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
];

document.querySelector<HTMLDivElement>('#app')!.innerHTML = `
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

  // Fallback for browsers that don't support view transitions
  if (!document.startViewTransition) {
    showDetail(badge);
    return;
  }

  // 1. Assign transition name to the SOURCE element
  sourceIcon.style.viewTransitionName = 'hero-badge';

  // 2. Start the transition
  const transition = document.startViewTransition(() => {
    // 3. Remove transition name from source
    sourceIcon.style.viewTransitionName = 'none';
    
    // 4. Update DOM for detail view
    showDetail(badge);
    
    // 5. Assign transition name to the TARGET element
    detailIcon.style.viewTransitionName = 'hero-badge';
  });

  // 6. Cleanup after transition completes
  transition.finished.finally(() => {
    detailIcon.style.viewTransitionName = 'none';
  });
});

closeBtn.addEventListener('click', () => {
  if (!currentActiveId) return;

  const sourceIcon = document.getElementById(`icon-${currentActiveId}`)!;

  if (!document.startViewTransition) {
    hideDetail();
    return;
  }

  // 1. Assign transition name to the TARGET (which is currently the detail icon)
  detailIcon.style.viewTransitionName = 'hero-badge';

  const transition = document.startViewTransition(() => {
    // 2. Remove transition name from detail icon
    detailIcon.style.viewTransitionName = 'none';
    
    // 3. Update DOM to hide detail view
    hideDetail();
    
    // 4. Assign transition name back to the grid icon
    sourceIcon.style.viewTransitionName = 'hero-badge';
  });

  transition.finished.finally(() => {
    sourceIcon.style.viewTransitionName = 'none';
    currentActiveId = null;
  });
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
