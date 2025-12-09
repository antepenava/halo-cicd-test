-- liquibase formatted sql
-- changeset HALO:1764329000475 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\sdb_icsr_data.sql
-- sqlcl_snapshot src/database/halo/synonyms/sdb_icsr_data.sql:null:3850e76d95a89a98a12783903aa3cd19e80c8be2:create

create or replace editionable synonym halo.sdb_icsr_data for halodb.vw_sdb_icsr_data;

