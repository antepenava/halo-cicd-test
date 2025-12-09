-- liquibase formatted sql
-- changeset HALO:1764328980759 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_whodd_cluster_members.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_whodd_cluster_members.sql:null:271b12b5f4b6cb8522caa79511af7e81d7c86252:create

create or replace editionable synonym halo.gom_whodd_cluster_members for halodb.vw_gom_whodd_cluster_members;

