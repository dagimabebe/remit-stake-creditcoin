import { RemittanceDeposited, LTVUpdated } from "../generated/RemitStackVault/RemitStackVault"
import { RemittanceDeposited as RemittanceEntity, LTVUpdated as LTVEntity } from "../generated/schema"

export function handleRemittanceDeposited(event: RemittanceDeposited): void {
  let entity = new RemittanceEntity(event.transaction.hash.toHex() + "-" + event.logIndex.toString())
  entity.user = event.params.user
  entity.amount = event.params.amount
  entity.corridorId = event.params.corridorId
  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.save()
}
