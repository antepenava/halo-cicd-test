-- liquibase formatted sql
-- changeset HALO:1764328989775 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_device_info_gmdn_cts.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_device_info_gmdn_cts.sql:null:f5945797d1a5442a89454a5cc4f1956b056939a6:create

create or replace editionable synonym halo.mir_device_info_gmdn_cts for halodb.vw_mir_device_info_gmdn_cts;

