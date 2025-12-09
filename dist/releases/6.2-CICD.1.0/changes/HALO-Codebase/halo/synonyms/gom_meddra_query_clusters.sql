-- liquibase formatted sql
-- changeset HALO:1764328972995 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_meddra_query_clusters.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_meddra_query_clusters.sql:null:81ae8f435058eb15e673b3c82a07c8d995692f05:create

create or replace editionable synonym halo.gom_meddra_query_clusters for halodb.vw_gom_meddra_query_clusters;

