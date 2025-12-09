-- liquibase formatted sql
-- changeset HALO:1764329002140 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\tmp_json_import_prohalo.sql
-- sqlcl_snapshot src/database/halo/synonyms/tmp_json_import_prohalo.sql:null:909613bdd574fc9dcf76106b8cee12284ad02ac7:create

create or replace editionable synonym halo.tmp_json_import_prohalo for halodb.vw_tmp_json_import_prohalo;

