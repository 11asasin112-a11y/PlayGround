const $ = (id) => document.getElementById(id);

function renderEmptyGame() {
  const emptyLabel = '<span class="empty-mark">NO CARD DATA</span>';
  ['ai-field', 'player-field', 'player-backrow'].forEach((id) => {
    $(id).innerHTML = emptyLabel;
  });

  $('match-status').textContent = 'NO CARD DATA';
  $('turn-label').textContent = 'TURN --';
  $('phase-label').textContent = 'DUEL UNAVAILABLE';
  $('turn-hint').textContent = 'カードデータがありません';
  $('ai-state').textContent = 'カード未登録';
  $('player-status').textContent = 'カード未登録';
  $('ai-lp').textContent = '8000';
  $('player-lp').textContent = '8000';
  $('ai-life-bar').style.width = '100%';
  $('player-life-bar').style.width = '100%';
  $('ai-deck-count').textContent = '00';
  $('player-deck-count').textContent = '00';
  $('ai-grave-count').textContent = '00';
  $('player-grave-count').textContent = '00';
  $('backrow-count').textContent = '00 / 03';
  $('hand-count').textContent = 'HAND / 00';
  $('hand').innerHTML = '<p class="empty-hand">カードデータはすべて削除されました。</p>';
  $('selection-title').textContent = 'カードデータがありません';
  $('selection-detail').textContent = 'カードが登録されるまでデュエルを開始できません';
  $('action-buttons').replaceChildren();
  $('end-turn').disabled = true;
  $('match-status').textContent = 'NO CARD DATA';
  $('rules-button').addEventListener('click', () => $('rules-dialog').showModal());
  $('close-rules').addEventListener('click', () => $('rules-dialog').close());
  $('start-duel').disabled = true;
}

renderEmptyGame();
