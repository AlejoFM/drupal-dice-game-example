(function (Drupal, once) {
  Drupal.behaviors.diceGame = {
    attach: function (context, settings) {
      once('diceGame', '#dice-roll-btn', context).forEach(function (button) {
        var diceDisplay = context.querySelector('#dice-display');

        button.addEventListener('click', function () {
          diceDisplay.classList.add('dice-display--rolling');

          setTimeout(function () {
            var value = Math.floor(Math.random() * 6) + 1;
            diceDisplay.textContent = value;
            diceDisplay.classList.remove('dice-display--rolling');
          }, 500);
        });
      });
    }
  };
})(Drupal, once);

