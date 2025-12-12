<?php

namespace Drupal\dice_game\Controller;

use Drupal\Core\Controller\ControllerBase;

class DiceGameController extends ControllerBase {

  public function page() {
    $config = $this->config('dice_game.settings');

    $consignas = [];
    for ($i = 1; $i <= 7; $i++) {
      $value = $config->get("consigna_$i");
      $consignas[] = $value ?: '';
    }

    return [
      '#theme' => 'dice_game_page',
      '#consignas' => $consignas,
      '#attached' => [
        'library' => ['dice_game/dice_game'],
      ],
      '#cache' => [
        'tags' => ['config:dice_game.settings'],
      ],
    ];
  }
}

