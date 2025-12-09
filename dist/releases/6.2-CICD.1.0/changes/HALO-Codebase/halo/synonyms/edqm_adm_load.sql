-- liquibase formatted sql
-- changeset HALO:1764328960326 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\edqm_adm_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/edqm_adm_load.sql:null:1565f1c84db92ed16cd088013a5e4c957586520c:create

create or replace editionable synonym halo.edqm_adm_load for halodb.vw_edqm_adm_load;

