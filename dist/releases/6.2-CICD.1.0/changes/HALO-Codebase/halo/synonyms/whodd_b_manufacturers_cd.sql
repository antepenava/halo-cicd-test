-- liquibase formatted sql
-- changeset HALO:1764329003877 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_b_manufacturers_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_b_manufacturers_cd.sql:null:00d5633ea7e24cbee259f58a31b952b74113b451:create

create or replace editionable synonym halo.whodd_b_manufacturers_cd for halodb.vw_whodd_b_manufacturers_cd;

