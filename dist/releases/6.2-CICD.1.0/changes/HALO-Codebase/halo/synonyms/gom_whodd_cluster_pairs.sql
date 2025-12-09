-- liquibase formatted sql
-- changeset HALO:1764328980819 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_whodd_cluster_pairs.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_whodd_cluster_pairs.sql:null:5cad67656ff500e81f27e2f824153895a4dbd745:create

create or replace editionable synonym halo.gom_whodd_cluster_pairs for halodb.vw_gom_whodd_cluster_pairs;

