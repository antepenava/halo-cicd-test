-- liquibase formatted sql
-- changeset HALO:1764328974243 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_process_child_list.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_process_child_list.sql:null:58063aae61a5181aa8e294f8ce191f143dcc9d71:create

create or replace editionable synonym halo.gom_process_child_list for halodb.vw_gom_process_child_list;

