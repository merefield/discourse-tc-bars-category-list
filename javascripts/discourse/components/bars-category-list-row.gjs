import Component from "@glimmer/component";
import DecoratedHtml from "discourse/components/decorated-html";
import categoryColorVariable from "discourse/helpers/category-color-variable";
import dirSpan from "discourse/helpers/dir-span";
import { gt } from "discourse/truth-helpers";
import { i18n } from "discourse-i18n";
import BarsCategorySubcategoryItem from "./bars-category-subcategory-item";
import BarsCategorySubcategoryRow from "./bars-category-subcategory-row";
import BarsCategoryTitleLink from "./bars-category-title-link";

export default class BarsCategoryListRow extends Component {
  get category() {
    return this.args.category;
  }

  get listType() {
    return this.args.listType || "normal";
  }

  get isMuted() {
    return (
      (this.category?.isMuted && this.listType === "normal") ||
      (!this.category?.isMuted && this.listType === "muted")
    );
  }

  get slugPath() {
    return this.category?.path?.substring("/c/".length);
  }

  <template>
    <tr
      data-category-id={{this.category.id}}
      data-notification-level={{this.category.notificationLevelString}}
      class="{{if
          this.category.description_excerpt
          'has-description'
          'no-description'
        }}
        {{if this.category.uploaded_logo.url 'has-logo' 'no-logo'}}"
    >
      <td
        class="category {{if this.isMuted 'muted'}}"
        style={{categoryColorVariable this.category.color}}
      >
        <BarsCategoryTitleLink @category={{this.category}} />

        {{#if this.category.description_excerpt}}
          <div class="category-description">
            <DecoratedHtml
              @html={{dirSpan
                this.category.description_excerpt
                htmlSafe="true"
              }}
            />
          </div>
        {{/if}}

        {{#if this.category.isGrandParent}}
          <table class="category-list subcategories-with-subcategories">
            <tbody>
              {{#each this.category.subcategories as |subcategory|}}
                <BarsCategorySubcategoryRow
                  @category={{subcategory}}
                  @listType={{this.listType}}
                />
              {{/each}}
              {{#if (gt this.category.unloadedSubcategoryCount 0)}}
                {{i18n
                  "category_row.subcategory_count"
                  count=this.category.unloadedSubcategoryCount
                }}
              {{/if}}
            </tbody>
          </table>
        {{else if this.category.subcategories}}
          <div class="subcategories">
            {{#each this.category.subcategories as |subcategory|}}
              <BarsCategorySubcategoryItem
                @category={{subcategory}}
                @listType={{this.listType}}
              />
            {{/each}}
            {{#if (gt this.category.unloadedSubcategoryCount 0)}}
              <div class="subcategories__more-subcategories">
                <a href={{this.category.url}}>
                  {{i18n
                    "category_row.subcategory_count"
                    count=this.category.unloadedSubcategoryCount
                  }}
                </a>
              </div>
            {{/if}}
          </div>
        {{/if}}
      </td>
    </tr>
  </template>
}
