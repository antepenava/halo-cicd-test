-- liquibase formatted sql
-- changeset HALODB:1764329664410 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_meddra_dict_xml_full.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_meddra_dict_xml_full.sql:null:84c55a368727303c865e726e290aab9e15bf19c3:create

create table halodb.gom_meddra_dict_xml_full (
    data                        clob,
    version                     number not null enable,
    language                    varchar2(2 byte) not null enable,
    data_raw                    clob,
    data_long                   clob,
    entity_id                   number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ),
    gom_meddra_dict_xml_full_id number default ( halo.seq_gom_meddra_dict_xml_full_pk.nextval ) not null enable,
    last_modified_date          timestamp(6)
);

