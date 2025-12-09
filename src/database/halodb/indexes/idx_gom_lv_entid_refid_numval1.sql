create index halodb.idx_gom_lv_entid_refid_numval1 on
    halodb.gom_lv (
        entity_id,
        lv_refid,
        lv_numval1
    );


-- sqlcl_snapshot {"hash":"573414eb239263f65c31758c3064b605b0d51f77","type":"INDEX","name":"IDX_GOM_LV_ENTID_REFID_NUMVAL1","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_LV_ENTID_REFID_NUMVAL1</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_LV</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LV_REFID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LV_NUMVAL1</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}