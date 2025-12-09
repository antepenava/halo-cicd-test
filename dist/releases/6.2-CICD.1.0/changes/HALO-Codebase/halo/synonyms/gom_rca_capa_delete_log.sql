-- liquibase formatted sql
-- changeset HALO:1764328975775 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_rca_capa_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_rca_capa_delete_log.sql:null:b8ceac81dc1cd0dc3540697feedb6df18a6e584d:create

create or replace editionable synonym halo.gom_rca_capa_delete_log for halodb.vw_gom_rca_capa_delete_log;

