-- liquibase formatted sql
-- changeset HALO:1764328967152 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_c_x_references_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_c_x_references_delete_log.sql:null:ea31f2f30ce03621306b29306450718983d6e5bc:create

create or replace editionable synonym halo.gom_e2br3_c_x_references_delete_log for halodb.vw_gom_e2br3_c_x_references_delete_log;

