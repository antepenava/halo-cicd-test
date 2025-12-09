-- liquibase formatted sql
-- changeset HALODB:1764329669745 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_risk_x_rmm.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_risk_x_rmm.sql:null:d3b8ec1d98ff96f11ed008dba311a7102f2c7ccc:create

create table halodb.gom_risk_x_rmm (
    rxr_id             number default halo.gom_risk_x_rmm_seq.nextval,
    rxr_riskid         number,
    rxr_rmmid          number,
    risk_revision      number default 1 not null enable,
    rmm_revision       number default 1 not null enable,
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.gom_risk_x_rmm_pk on
    halodb.gom_risk_x_rmm (
        rxr_id
    );

alter table halodb.gom_risk_x_rmm
    add constraint gom_risk_x_rmm_pk
        primary key ( rxr_id )
            using index halodb.gom_risk_x_rmm_pk enable;

