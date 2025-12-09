create index halodb.idx_gom_lv_entid_refid_numval12 on
    halodb.gom_lv (
        entity_id,
        lv_refid,
        lv_numval1,
        lv_numval2
    );


-- sqlcl_snapshot {"hash":"e1f57582715bc960d3244673d6c773c31011d29f","type":"INDEX","name":"IDX_GOM_LV_ENTID_REFID_NUMVAL12","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_LV_ENTID_REFID_NUMVAL12</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_LV</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LV_REFID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LV_NUMVAL1</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LV_NUMVAL2</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}