-- liquibase formatted sql
-- changeset HALO:1764329012327 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_field_configurations.sql
-- sqlcl_snapshot src/database/halo/views/gom_field_configurations.sql:null:69a0d58f8cd2ae79f60e69515566cd3969b62789:create

create or replace force editionable view halo.gom_field_configurations (
    item_page_id,
    item_name,
    help_text,
    help_text_item
) as
    select
        gc.child_num_1      item_page_id,
        gc.child_char255_1  item_name,
        gc.child_char4000_1 help_text,
        ai.item_help_text   help_text_item
    from
             gom_process_child gc
        join apex_application_page_items ai on ai.page_id = gc.child_num_1
                                               and ai.item_name = gc.child_char255_1
                                               and ai.application_id = gom_get_common_profile_value('Core config', 'Application Id')
        join gom_process_master          gm on gm.master_id = gc.child_id
                                      and gm.revision = gc.child_revision
                                      and nvl(gm.master_deactivated, 0) = 0
    where
            gc.child_current_revision = 1
        and gc.page_id = 36;

