-- liquibase formatted sql
-- changeset HALODB:1764329289230 stripComments:false  logicalFilePath:HALO-Codebase\halodb\materialized_views\gom_kpi_data_org.sql
-- sqlcl_snapshot src/database/halodb/materialized_views/gom_kpi_data_org.sql:null:854e36fd18d45611460392c4d07585b0a0f401cd:create

create materialized view halodb.gom_kpi_data_org (
    entity_id,
    process,
    process_id,
    orgentity_id,
    kpi_low,
    kpi_high,
    orgentity,
    allinstances,
    ok_pct,
    css,
    notok,
    wf_id
) build immediate using index
    refresh force
    on demand
    using enforced constraints
    disable on query computation
    disable query rewrite
as
    select
        entity_id,
        process,
        process_id,
        orgentity_id,
        kpi_low,
        kpi_high,
        orgentity,
        allinstances,
        ok_pct,
        case
            when ok_pct < kpi_low  then
                'data-style="background-color:darkred;color:white;text-align:center;"'
            when ok_pct < kpi_high then
                'data-style="background-color:orange;color:white;text-align:center;"'
            else
                'data-style="background-color:green;color:white;text-align:center;"'
        end css,
        notok,
        wf_id
    from
        (
            select
                main.entity_id,
                main.process,
                main.kpi_low,
                main.kpi_high,
                main.orgentity,
                main.allinstances,
                notok.val                                                                notok,
                main.process_id                                                          process_id,
                main.orgentity_id                                                        orgentity_id,
                round((main.allinstances - nvl(notok.val, 0)) / main.allinstances * 100) ok_pct,
                main.wf_id                                                               wf_id
            from
                (
                    select
                        gi.entity_id,
                        gw.wf_name             process,
                        gw.wf_kpi_low          kpi_low,
                        gw.wf_kpi_high         kpi_high,
                        orgentity.orgentity    orgentity,
                        orgentity.orgentity_id orgentity_id,
                        count(*)               allinstances,
                        gw.wf_coreprocess      process_id,
                        gw.wf_id               wf_id
                    from
                             gom_wf_task_instance gi
                        join gom_wf gw on gw.wf_id = gi.wf_id
                        join gom_process_master gm
                        join (
                            select
                                gm.master_title orgentity,
                                gm.master_id    orgentity_id
                            from
                                     gom_process_master gm
                                join gom_orgentities go on go.orgentities_id = gm.master_id
                                                           and go.current_revision = 1
                            where
                                gm.master_wf_id in ( 83, 1282 )
                                and gm.current_revision = 1
                                and nvl(gm.master_deactivated, 0) = 0
                        )      orgentity on orgentity.orgentity_id = gm.master_orgentity_id on gm.master_id = gi.wf_task_processrecordid
                                                                                          and gm.revision = gi.process_record_revision
                    where
                            gi.wf_task_instance_completed = 1
                        and gi.wf_task_instance_completedtime > current_date - 31
                    group by
                        gi.entity_id,
                        gw.wf_name,
                        gw.wf_kpi_low,
                        gw.wf_kpi_high,
                        orgentity.orgentity,
                        orgentity.orgentity_id,
                        gw.wf_coreprocess,
                        gw.wf_id
                ) main
                left join (
                    select
                        gi.entity_id,
                        gw.wf_name          process,
                        orgentity.orgentity orgentity,
                        count(*)            val
                    from
                             gom_wf_task_instance gi
                        join gom_wf gw on gw.wf_id = gi.wf_id
                        join gom_process_master gm
                        join (
                            select
                                gm.master_title orgentity,
                                gm.master_id    orgentity_id
                            from
                                     gom_process_master gm
                                join gom_orgentities go on go.orgentities_id = gm.master_id
                                                           and go.current_revision = 1
                            where
                                gm.master_wf_id in ( 83, 1282 )
                                and gm.current_revision = 1
                                and nvl(gm.master_deactivated, 0) = 0
                        )      orgentity on orgentity.orgentity_id = gm.master_orgentity_id on gm.master_id = gi.wf_task_processrecordid
                                                                                          and gm.revision = gi.process_record_revision
                    where
                        ( gi.wf_task_instance_completedlate = 1
                          or gi.wf_task_instance_routedback = 1 )
                        and gi.wf_task_instance_completedtime > current_date - 31
                    group by
                        gi.entity_id,
                        gw.wf_name,
                        orgentity.orgentity
                ) notok on notok.entity_id = main.entity_id
                           and notok.process = main.process
                           and notok.orgentity = main.orgentity
        );

