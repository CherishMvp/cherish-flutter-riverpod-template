import './style.css';
import { setNavigationBarTitle } from '@cherish/miniapp-sdk';

document.querySelector<HTMLDivElement>('#app')!.innerHTML = `
  <div class="title">Lucky Draw</div>
  
  <div class="wheel-container">
    <div class="pointer"></div>
    <div class="wheel" id="wheel"></div>
    <div class="center-btn" id="spinBtn">SPIN</div>
  </div>

  <div class="modal-overlay" id="modal">
    <div class="modal-content">
      <div class="modal-title">Congratulations!</div>
      <div class="modal-prize" id="prizeText">You won an iPhone 15!</div>
      <button class="modal-btn" id="closeBtn">Awesome!</button>
    </div>
  </div>
`;

// Initialize the MiniApp SDK
setNavigationBarTitle('幸运大转盘');

const wheel = document.getElementById('wheel')!;
const spinBtn = document.getElementById('spinBtn')!;
const modal = document.getElementById('modal')!;
const closeBtn = document.getElementById('closeBtn')!;
const prizeText = document.getElementById('prizeText')!;

// 6 segments, 60 degrees each
const prizes = [
  "Better Luck Next Time", // 0-60
  "iPhone 15 Pro Max",     // 60-120
  "$100 Cash Coupon",      // 120-180
  "Thank You!",            // 180-240
  "iPad Air",              // 240-300
  "Mystery Box"            // 300-360
];

let currentRotation = 0;
let isSpinning = false;

spinBtn.addEventListener('click', () => {
  if (isSpinning) return;
  isSpinning = true;

  // Spin at least 5 times (1800 deg) + random angle
  const extraSpins = 5 * 360;
  const randomAngle = Math.floor(Math.random() * 360);
  currentRotation += extraSpins + randomAngle;

  // Apply rotation
  wheel.style.transform = `rotate(${currentRotation}deg)`;

  // Wait for animation to finish (4 seconds in CSS)
  setTimeout(() => {
    isSpinning = false;
    
    // Calculate winning segment
    // The pointer is at the TOP (270 degrees in CSS mathematical terms, or just offset by 0 depending on the gradient).
    // Our conic gradient starts at 0deg at the TOP.
    // As the wheel spins clockwise, the segment at the top goes backwards.
    const normalizedRotation = currentRotation % 360;
    
    // Since pointer is at 0deg (top), and we rotated clockwise by X degrees,
    // the segment currently at 0deg is the one that was originally at 360 - X degrees.
    const winningDegree = (360 - normalizedRotation) % 360;
    
    // Each segment is 60 degrees
    const prizeIndex = Math.floor(winningDegree / 60);
    const wonPrize = prizes[prizeIndex];

    prizeText.innerText = wonPrize === "Better Luck Next Time" || wonPrize === "Thank You!" 
      ? wonPrize 
      : `You won: ${wonPrize}!`;
      
    modal.classList.add('active');
  }, 4000);
});

closeBtn.addEventListener('click', () => {
  modal.classList.remove('active');
});
