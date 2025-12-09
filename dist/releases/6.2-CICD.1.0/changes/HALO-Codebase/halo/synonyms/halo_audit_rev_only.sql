-- liquibase formatted sql
-- changeset HALO:1764328981012 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\halo_audit_rev_only.sql
-- sqlcl_snapshot src/database/halo/synonyms/halo_audit_rev_only.sql:null:5730ac21179a27592504b917b635bde420e26429:create

create or replace editionable synonym halo.halo_audit_rev_only for halodb.vw_halo_audit_rev_only;

