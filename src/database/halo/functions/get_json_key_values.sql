create or replace function halo.get_json_key_values (
    p_json_doc clob
) return halo.nv_pair_table
    pipelined
as
    jo      json_object_t;
    jo_keys json_key_list;
begin
    jo := json_object_t(p_json_doc);
    jo := jo.get_object('MHRA_CUSTOM');
    jo_keys := jo.get_keys();
    for i in 1..jo_keys.count loop
        pipe row ( halo.nv_pair_t(
            jo_keys(i),
            jo.get_string(jo_keys(i))
        ) );
    end loop;

end;
/


-- sqlcl_snapshot {"hash":"80cd681d3ccb03416c38b440ea18426c805b0478","type":"FUNCTION","name":"GET_JSON_KEY_VALUES","schemaName":"HALO","sxml":""}