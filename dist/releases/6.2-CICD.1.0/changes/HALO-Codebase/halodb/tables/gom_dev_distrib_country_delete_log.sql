-- liquibase formatted sql
-- changeset HALODB:1764329647835 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_dev_distrib_country_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_dev_distrib_country_delete_log.sql:null:2b899e18a13f580e78aa1370138ec95fb129f6fc:create

create table halodb.gom_dev_distrib_country_delete_log (
    gom_dev_distrib_country_id number not null enable,
    deleted_rowid              varchar2(20 char) not null enable,
    deleted_by                 varchar2(60 char),
    session_id                 varchar2(20 char),
    deleted_timestamp          timestamp(6),
    entity_id                  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    pk                         number default ( halo.seq_gom_dev_distrib_country_delete_log_pk.nextval ) not null enable
);

