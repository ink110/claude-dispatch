/// Keep project names, paths and commands out of the system menu bar.
enum MenuSummary {
    static func text(pending: Int, waiting: Int, stale: Int, running: Int, degraded: Bool) -> String {
        var parts = ["Claude Dispatch"]
        if pending > 0 { parts.append("\(pending) 个等你处理") }
        if waiting > 0 { parts.append("\(waiting) 个等待输入") }
        if stale > 0 { parts.append("\(stale) 个可能卡住") }
        if running > 0 { parts.append("\(running) 个运行中") }
        if parts.count == 1 { parts.append("暂无活跃任务") }
        if degraded { parts.append("数据降级（正在用会话注册表兜底）") }
        return parts.joined(separator: " · ")
    }
}
