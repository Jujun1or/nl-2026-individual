using Base.Threads
function longest_run(v)
    isempty(v) && return 0
    best = current = 1
    for i in 2:length(v)
        current = v[i] == v[i-1] ? current + 1 : 1
        best = max(best, current)
    end
    best
end
function main()
    data = [1,1,1,2,2,3,3,3,3,4,4,1,1,1,1,1,2,2]
    chunks = [data[i:min(i+4,end)] for i in 1:5:length(data)]
    results = fetch.([Threads.@spawn longest_run(chunk) for chunk in chunks])
    println("Данные: ", data)
    println("Максимум по отдельным участкам: ", maximum(results))
    println("Максимальная серия всего ряда: ", longest_run(data))
end
main()
