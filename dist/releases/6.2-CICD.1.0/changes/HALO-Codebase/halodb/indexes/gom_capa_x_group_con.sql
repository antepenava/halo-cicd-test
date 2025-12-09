-- liquibase formatted sql
-- changeset HALODB:1764329096153 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_capa_x_group_con.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_capa_x_group_con.sql:null:999f61a4c53250b3f3de28912f106ca20c3bc333:create

create unique index halodb.gom_capa_x_group_con on
    halodb.gom_capa_x_group (
        cxg_capaid,
        cxg_groupid,
        capa_revision,
        entity_id
    );

