const state = {
  index: 0,
  playing: true
};

function handle(action){
  if(action === 'next') state.index++;
  if(action === 'prev') state.index--;
  if(action === 'toggle') state.playing = !state.playing;
}

export default { state, handle };
