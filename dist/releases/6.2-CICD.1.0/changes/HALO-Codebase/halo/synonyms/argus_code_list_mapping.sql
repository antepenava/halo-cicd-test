-- liquibase formatted sql
-- changeset HALO:1764328959849 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\argus_code_list_mapping.sql
-- sqlcl_snapshot src/database/halo/synonyms/argus_code_list_mapping.sql:null:ebde7736679f1f7af39dc7fef94ffc7548ca1e66:create

create or replace editionable synonym halo.argus_code_list_mapping for halodb.vw_argus_code_list_mapping;

