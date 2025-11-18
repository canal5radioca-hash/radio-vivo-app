// Inicializar Capacitor
document.addEventListener('DOMContentLoaded', async () => {
    try {
        // Cargar módulos de Capacitor dinámicamente
        const { App } = await import('@capacitor/app');
        const { StatusBar, Style } = await import('@capacitor/status-bar');
        
        // Configurar Status Bar
        await StatusBar.setStyle({ style: Style.Light });
        await StatusBar.setBackgroundColor({ color: '#667eea' });
        
        // Manejar botón atrás en Android
        App.addListener('backButton', ({ canGoBack }) => {
            if (!canGoBack) {
                App.exitApp();
            } else {
                window.history.back();
            }
        });
    } catch (e) {
        console.log('Capacitor no disponible (modo web)');
    }
});

// Reproductor de Radio
const radioPlayer = document.getElementById('radioPlayer');
const playRadioBtn = document.getElementById('playRadioBtn');
const radioVolume = document.getElementById('radioVolume');
const radioStatus = document.getElementById('radioStatus');

// URL de la radio - CAMBIAR ESTA URL POR LA DE TU RADIO
const RADIO_URL = 'https://stream.zeno.fm/your-radio-stream'; // Reemplazar con tu URL de radio

let isRadioPlaying = false;

// Configurar volumen inicial
radioPlayer.volume = 1.0;

// Eventos del reproductor de radio
radioPlayer.addEventListener('play', () => {
    isRadioPlaying = true;
    playRadioBtn.classList.add('playing');
    playRadioBtn.innerHTML = '<span class="play-icon">⏸</span>';
    radioStatus.textContent = 'Reproduciendo...';
});

radioPlayer.addEventListener('pause', () => {
    isRadioPlaying = false;
    playRadioBtn.classList.remove('playing');
    playRadioBtn.innerHTML = '<span class="play-icon">▶</span>';
    radioStatus.textContent = 'Pausado';
});

radioPlayer.addEventListener('error', () => {
    isRadioPlaying = false;
    playRadioBtn.classList.remove('playing');
    playRadioBtn.innerHTML = '<span class="play-icon">▶</span>';
    radioStatus.textContent = 'Error al cargar';
    alert('Error al reproducir la radio. Verifica la URL de la emisora.');
});

radioPlayer.addEventListener('loadstart', () => {
    radioStatus.textContent = 'Cargando...';
});

radioPlayer.addEventListener('canplay', () => {
    radioStatus.textContent = 'Listo';
});

// Botón play/pause radio
playRadioBtn.addEventListener('click', () => {
    if (!radioPlayer.src) {
        radioPlayer.src = RADIO_URL;
    }
    
    if (isRadioPlaying) {
        radioPlayer.pause();
    } else {
        radioPlayer.play().catch(err => {
            console.error('Error al reproducir:', err);
            alert('Error al iniciar la reproducción. Verifica la conexión a internet.');
        });
    }
});

// Control de volumen radio
radioVolume.addEventListener('input', (e) => {
    const volume = e.target.value / 100;
    radioPlayer.volume = volume;
});

// Reproductor de Video
const videoPlayer = document.getElementById('videoPlayer');
const videoUrl = document.getElementById('videoUrl');
const loadVideoBtn = document.getElementById('loadVideoBtn');

// Función para convertir URLs de YouTube/Vimeo a formato embed
function convertToEmbedUrl(url) {
    if (!url) return null;
    
    // YouTube
    const youtubeRegex = /(?:youtube\.com\/(?:[^\/]+\/.+\/|(?:v|e(?:mbed)?)\/|.*[?&]v=)|youtu\.be\/)([^"&?\/\s]{11})/;
    const youtubeMatch = url.match(youtubeRegex);
    if (youtubeMatch) {
        return `https://www.youtube.com/embed/${youtubeMatch[1]}`;
    }
    
    // Vimeo
    const vimeoRegex = /(?:vimeo\.com\/)(?:.*\/)?(\d+)/;
    const vimeoMatch = url.match(vimeoRegex);
    if (vimeoMatch) {
        return `https://player.vimeo.com/video/${vimeoMatch[1]}`;
    }
    
    // Si es una URL directa de video
    if (url.match(/\.(mp4|webm|ogg|mov)(\?.*)?$/i)) {
        return url;
    }
    
    return url;
}

// Cargar video
loadVideoBtn.addEventListener('click', () => {
    const url = videoUrl.value.trim();
    if (!url) {
        alert('Por favor ingresa una URL de video');
        return;
    }
    
    const embedUrl = convertToEmbedUrl(url);
    
    // Si es YouTube o Vimeo, usar iframe
    if (embedUrl.includes('youtube.com/embed') || embedUrl.includes('vimeo.com/video')) {
        videoPlayer.style.display = 'none';
        
        // Crear o actualizar iframe
        let iframe = document.querySelector('.video-iframe');
        if (!iframe) {
            iframe = document.createElement('iframe');
            iframe.className = 'video-iframe';
            iframe.setAttribute('allowfullscreen', '');
            iframe.setAttribute('playsinline', '');
            iframe.style.width = '100%';
            iframe.style.height = '250px';
            iframe.style.borderRadius = '15px';
            iframe.style.border = 'none';
            videoPlayer.parentNode.insertBefore(iframe, videoPlayer);
        }
        
        iframe.src = embedUrl;
    } else {
        // Video directo
        const iframe = document.querySelector('.video-iframe');
        if (iframe) {
            iframe.style.display = 'none';
        }
        videoPlayer.style.display = 'block';
        videoPlayer.src = embedUrl;
    }
});

// Permitir Enter para cargar video
videoUrl.addEventListener('keypress', (e) => {
    if (e.key === 'Enter') {
        loadVideoBtn.click();
    }
});

