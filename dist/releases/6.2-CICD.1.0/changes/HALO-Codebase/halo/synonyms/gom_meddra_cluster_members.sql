-- liquibase formatted sql
-- changeset HALO:1764328972794 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_meddra_cluster_members.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_meddra_cluster_members.sql:null:c8eaf6bb39eab1a6418cafc55297b16e71dc752f:create

create or replace editionable synonym halo.gom_meddra_cluster_members for halodb.vw_gom_meddra_cluster_members;

