-- liquibase formatted sql
-- changeset HALODB:1764329096293 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_data_load_templates_con.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_data_load_templates_con.sql:null:5961e41595cf24cbfebff1a4873e949542ba877b:create

create unique index halodb.gom_data_load_templates_con on
    halodb.gom_data_load_templates (
        gom_dl_map_name,
        gom_dl_map_source_field,
        gom_dl_map_target_item_name,
        entity_id
    );

