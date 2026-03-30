/* global settings, themePrefix */

import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import { on } from "@ember/modifier";
import { action } from "@ember/object";
import didInsert from "@ember/render-modifiers/modifiers/did-insert";
import { service } from "@ember/service";
import ConditionalLoadingSpinner from "discourse/components/conditional-loading-spinner";
import icon from "discourse/helpers/d-icon";
import { popupAjaxError } from "discourse/lib/ajax-error";
import CategoryList from "discourse/models/category-list";
import { i18n } from "discourse-i18n";
import BarsCategoryListRow from "./bars-category-list-row";

export default class BarsCategoryList extends Component {
  @service store;

  @tracked categories = [];
  @tracked loading = false;
  @tracked loaded = false;
  @tracked showMuted = false;

  get filteredCategories() {
    return this.categories.filter((category) => !category.isHidden);
  }

  get mutedCategories() {
    return this.categories.filter((category) => category.hasMuted);
  }

  get showMutedCategories() {
    return this.showMuted || this.filteredCategories.length === 0;
  }

  get showMutedSection() {
    return settings.show_muted_categories && this.mutedCategories.length > 0;
  }

  get mutedToggleIcon() {
    if (!this.mutedCategories.length) {
      return null;
    }

    return this.showMutedCategories ? "minus" : "plus";
  }

  @action
  async loadCategories() {
    if (this.loading || this.loaded) {
      return;
    }

    this.loading = true;

    try {
      const categoryList = await CategoryList.list(this.store);

      this.categories = categoryList.content || [];
      this.loaded = true;
    } catch (error) {
      popupAjaxError(error);
    } finally {
      this.loading = false;
    }
  }

  @action
  toggleShowMuted(event) {
    event.preventDefault();
    this.showMuted = !this.showMuted;
  }

  <template>
    <div {{didInsert this.loadCategories}} class="bars-category-list">
      <ConditionalLoadingSpinner @condition={{this.loading}} />

      {{#if this.loaded}}
        {{#if this.filteredCategories.length}}
          <table class="category-list bars-category-list__table">
            <thead>
              <tr>
                <th class="category">
                  <a href="/categories" class="bars-category-list__header">
                    {{i18n (themePrefix "header_title")}}
                  </a>
                </th>
              </tr>
            </thead>
            <tbody>
              {{#each this.filteredCategories as |category|}}
                <BarsCategoryListRow @category={{category}} />
              {{/each}}
            </tbody>
          </table>
        {{else}}
          <div class="bars-category-list__empty">
            {{i18n (themePrefix "no_categories")}}
          </div>
        {{/if}}

        {{#if this.showMutedSection}}
          <div class="muted-categories bars-category-list__muted">
            <a
              href
              class="muted-categories-link bars-category-list__muted-toggle"
              {{on "click" this.toggleShowMuted}}
            >
              <h3 class="muted-categories-heading">{{i18n
                  "categories.muted"
                }}</h3>
              {{#if this.mutedToggleIcon}}
                {{icon this.mutedToggleIcon}}
              {{/if}}
            </a>

            <table
              class="category-list bars-category-list__table
                {{unless this.showMutedCategories 'hidden'}}"
            >
              <tbody>
                {{#each this.mutedCategories as |category|}}
                  <BarsCategoryListRow
                    @category={{category}}
                    @listType="muted"
                  />
                {{/each}}
              </tbody>
            </table>
          </div>
        {{/if}}
      {{/if}}
    </div>
  </template>
}
