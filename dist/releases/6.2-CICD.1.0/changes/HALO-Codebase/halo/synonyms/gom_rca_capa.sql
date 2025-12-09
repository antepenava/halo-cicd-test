-- liquibase formatted sql
-- changeset HALO:1764328975698 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_rca_capa.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_rca_capa.sql:null:f735a75c63820e89313201ff51309af91a644291:create

create or replace editionable synonym halo.gom_rca_capa for halodb.vw_gom_rca_capa;

