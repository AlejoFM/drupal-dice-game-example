<?php

namespace Drupal\dice_game\Form;

use Drupal\Core\Form\ConfigFormBase;
use Drupal\Core\Form\FormStateInterface;
use Drupal\Core\Cache\Cache;

class DiceGameSettingsForm extends ConfigFormBase {

  protected function getEditableConfigNames() {
    return ['dice_game.settings'];
  }

  public function getFormId() {
    return 'dice_game_settings_form';
  }

  public function buildForm(array $form, FormStateInterface $form_state) {
    $config = $this->config('dice_game.settings');

    for ($i = 1; $i <= 7; $i++) {
      $form["consigna_$i"] = [
        '#type' => 'textarea',
        '#title' => "Consigna $i",
        '#default_value' => $config->get("consigna_$i"),
        '#rows' => 2,
      ];
    }

    return parent::buildForm($form, $form_state);
  }

  public function submitForm(array &$form, FormStateInterface $form_state) {
    $config = $this->config('dice_game.settings');
    for ($i = 1; $i <= 7; $i++) {
      $value = $form_state->getValue("consigna_$i");
      $config->set("consigna_$i", $value ? trim($value) : '');
    }
    $config->save();

    // Limpiar caché para que los cambios se reflejen inmediatamente
    Cache::invalidateTags(['config:dice_game.settings']);

    parent::submitForm($form, $form_state);
  }
}

