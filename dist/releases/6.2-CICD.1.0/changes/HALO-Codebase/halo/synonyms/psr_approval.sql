-- liquibase formatted sql
-- changeset HALO:1764328999733 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\psr_approval.sql
-- sqlcl_snapshot src/database/halo/synonyms/psr_approval.sql:null:9210290747f02b103203faf96f9372521ed3707a:create

create or replace editionable synonym halo.psr_approval for halodb.vw_psr_approval;

