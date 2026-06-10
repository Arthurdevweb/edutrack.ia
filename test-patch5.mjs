async function testPatch() {
  try {
    const response = await fetch('https://x8ki-letl-twmt.n7.xano.io/api:U60ZFdcd/academic_tasks/1', {
      method: 'PATCH',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ 
        academic_tasks_id: 1,
        titulo: "Test",
        descricao: "Desc",
        data_vencimento: "2026-06-08",
        status: "concluida",
        subject_id: 1
       })
    });
    const text = await response.text();
    console.log("Status:", response.status);
    console.log("Response:", text);
  } catch (err) {
    console.error("Fetch error:", err);
  }
}

testPatch();
