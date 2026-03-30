import Component from "@glimmer/component";
import CategoryUnread from "discourse/components/category-unread";
import categoryLink from "discourse/helpers/category-link";

export default class BarsCategorySubcategoryItem extends Component {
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

  get unreadTopicsCount() {
    return this.category.unreadTopicsCount;
  }

  get newTopicsCount() {
    return this.category.newTopicsCount;
  }

  <template>
    {{#unless this.isMuted}}
      <span class="subcategory">
        {{categoryLink this.category hideParent="true"}}
        {{#unless @hideUnread}}
          <CategoryUnread
            @category={{this.category}}
            @unreadTopicsCount={{this.unreadTopicsCount}}
            @newTopicsCount={{this.newTopicsCount}}
          />
        {{/unless}}
      </span>
    {{/unless}}
  </template>
}
