import { mount } from "@vue/test-utils";
import PageSorter from "@/components/PageSorter.vue";

describe("PageSorter.vue", () => {
  it("emits the chosen sort type", async () => {
    const wrapper = mount(PageSorter, { props: { sortType: "timeDesc" } });

    await wrapper.find("select").setValue("timeAsc");

    expect(wrapper.emitted("selectChanged")).toEqual([["timeAsc"]]);
  });
});
