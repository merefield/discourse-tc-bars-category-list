import Component from "@glimmer/component";
import CategoryLogo from "discourse/components/category-logo";
import { categoryBadgeHTML } from "discourse/helpers/category-link";
import dirSpan from "discourse/helpers/dir-span";
import element from "discourse/helpers/element";
import { or } from "discourse/truth-helpers";

export default class BarsCategoryTitleLink extends Component {
  get displayName() {
    const categoryBadge = categoryBadgeHTML(this.args.category, {
      allowUncategorized: true,
      link: false,
    });

    return dirSpan(categoryBadge, { htmlSafe: "true" });
  }

  <template>
    {{#let (element (or @tagName "h3")) as |TagName|}}
      <TagName>
        <a class="category-title-link" href={{@category.url}}>
          <div class="category-text-title">
            <span class="category-name">{{this.displayName}}</span>
          </div>
          {{#if @category.uploaded_logo.url}}
            <CategoryLogo @category={{@category}} />
          {{/if}}
        </a>
      </TagName>
    {{/let}}
  </template>
}
