-- liquibase formatted sql
-- changeset HALODB:1764329648428 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_dev_si_period.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_dev_si_period.sql:null:77ef207970c3f2abbb9b7c2dba606d0d2395f464:create

create table halodb.gom_dev_si_period (
    gom_dev_si_period_id         number default halo.seq_gom_dev_si_period_pk.nextval not null enable,
    gom_dev_similar_incidents_id number,
    master_id                    number not null enable,
    revision                     number not null enable,
    start_date                   date,
    end_date                     date,
    country_sim_inc              number(*, 0),
    eea_ch_tr_sim_inc            number(*, 0),
    world_sim_inc                number(*, 0),
    country_sim_dev              number(*, 0),
    eea_ch_tr_sim_dev            number(*, 0),
    world_sim_dev                number(*, 0),
    period_type_id               number,
    created_date                 timestamp(6) default current_timestamp not null enable,
    last_modified_date           timestamp(6) default current_timestamp not null enable,
    entity_id                    number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    seq_num                      number(22, 0)
);

create unique index halodb.pk_gom_dev_si_period on
    halodb.gom_dev_si_period (
        gom_dev_si_period_id
    );

alter table halodb.gom_dev_si_period
    add constraint pk_gom_dev_si_period
        primary key ( gom_dev_si_period_id )
            using index halodb.pk_gom_dev_si_period enable;

