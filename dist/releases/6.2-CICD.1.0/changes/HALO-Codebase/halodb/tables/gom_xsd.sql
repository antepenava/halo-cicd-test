-- liquibase formatted sql
-- changeset HALODB:1764329676866 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_xsd.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_xsd.sql:null:f894706773aba634ae2d4cb4890ef5d5bfa7271b:create

create table halodb.gom_xsd (
    schema_name varchar2(100 char),
    xsd_xml     sys.xmltype,
    xsd_clob    clob,
    entity_id   number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gom_xsd_id  number default ( halo.seq_gom_xsd_pk.nextval ) not null enable
)
    parallel;

