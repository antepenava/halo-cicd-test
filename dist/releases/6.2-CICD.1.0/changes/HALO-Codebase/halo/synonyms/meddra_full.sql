-- liquibase formatted sql
-- changeset HALO:1764328984187 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_full.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_full.sql:null:97388a9c93e569b1df706df57874e8ecfce2909b:create

create or replace editionable synonym halo.meddra_full for halodb.vw_meddra_full;

