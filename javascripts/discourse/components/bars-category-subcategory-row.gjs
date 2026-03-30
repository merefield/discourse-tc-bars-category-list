import Component from "@glimmer/component";
import DecoratedHtml from "discourse/components/decorated-html";
import borderColor from "discourse/helpers/border-color";
import dirSpan from "discourse/helpers/dir-span";
import BarsCategorySubcategoryItem from "./bars-category-subcategory-item";
import BarsCategoryTitleLink from "./bars-category-title-link";

export default class BarsCategorySubcategoryRow extends Component {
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

  get isHidden() {
    return (
      (this.category?.isHidden && this.listType === "normal") ||
      (!this.category?.hasMuted && this.listType === "muted")
    );
  }

  <template>
    {{#unless this.isHidden}}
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
          style={{borderColor this.category.color}}
        >
          <BarsCategoryTitleLink @tagName="h4" @category={{this.category}} />
          {{#if this.category.description_excerpt}}
            <div class="category-description subcategory-description">
              <DecoratedHtml
                @html={{dirSpan
                  this.category.description_excerpt
                  htmlSafe="true"
                }}
              />
            </div>
          {{/if}}
          {{#if this.category.subcategories}}
            <div class="subcategories">
              {{#each this.category.subcategories as |subsubcategory|}}
                <BarsCategorySubcategoryItem
                  @category={{subsubcategory}}
                  @hideUnread={{true}}
                  @listType={{this.listType}}
                />
              {{/each}}
            </div>
          {{/if}}
        </td>
      </tr>
    {{/unless}}
  </template>
}
