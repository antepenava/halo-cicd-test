-- liquibase formatted sql
-- changeset HALO:1764328972866 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_meddra_clusters.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_meddra_clusters.sql:null:14a997f45786f1b6dcde2119cb51d011d86f694b:create

create or replace editionable synonym halo.gom_meddra_clusters for halodb.vw_gom_meddra_clusters;

