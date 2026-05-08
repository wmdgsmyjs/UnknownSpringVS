document.addEventListener('DOMContentLoaded', function() {
    const audio = document.getElementById('background-audio');
    if (audio) {
        audio.volume = 0.25;

        const audioControl = document.createElement('button');
        audioControl.textContent = '播放背景音乐';
        audioControl.type = 'button';
        audioControl.className = 'audio-control';
        document.body.appendChild(audioControl);

        audioControl.addEventListener('click', function() {
            if (audio.paused) {
                audio.play();
                this.textContent = '暂停背景音乐';
            } else {
                audio.pause();
                this.textContent = '播放背景音乐';
            }
        });
    }

    document.querySelectorAll('.cart-form').forEach(form => {
        form.addEventListener('submit', function() {
            const button = this.querySelector('.add-to-cart-btn');
            if (!button || button.disabled) {
                return;
            }

            button.textContent = '正在加入...';
            button.disabled = true;
        });
    });
});
