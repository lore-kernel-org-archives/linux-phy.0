Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D949606A685
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 09:34:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CQ442rZc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFoTiJ0r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JOlpq7ZGFxybAfaj0vAPXxTgsqfXhYXwCGfR5sNih34=; b=CQ442rZcpCbVja2JDuxPaHnYQm
	CUL4LRz7cJ0NQLwfpsszixNlDCAgFyyqerBGPXjlgdX23Zr2ercBmaT8T5KXs8VoowBCo4WKrysvu
	u3NGnyA1MC53sBPuz8zgcG7vLRahicGOm/MJsGpSIgSJUxKdYb2F2MhvrF3DPlBImcPfbx/Hazzot
	tNOCJyzHUK6SUIEGKl8lNKW2evwrlEvwj2aKH9GwZ5WbpWjPLuyTVQbOL05SshexHDeFKWdWDZkVi
	1+WOT60/TSN791aKqauTzp1K7aURBJ5kD+8xTpKoUQFg+HnlBX6pQHmJXPkFeUIrHHzeGA5oFKirr
	r/zxJXkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxmF-00000003wgo-11ws;
	Mon, 30 Nov 2026 09:34:27 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxmE-00000003wgW-1XBi
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 09:34:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B854E41239;
	Mon, 30 Nov 2026 09:34:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45BB61F00919;
	Mon, 30 Nov 2026 09:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796031265;
	bh=ZnOOaGqU0Zx2W760mN+zWoz9X6OJJpSNomgNwyOniBY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=BFoTiJ0rLvFTkWSxG9bmMbrNzP7ye+Xxfn/QA+yxmwBKp64GntgArwSlPaClfQKk1
	 3kfVrmpPP2QAOqyg2lGHP2xIOxjJpb6x32Mv+2/JbXL7zMPt6Oo4TFCroh8TPkGzo8
	 pvbzhTLInoPE/f9rkFARC1w7+i9Woj2X7MEVREyuMEognOGHeQsed6UrIA0CC8/f1T
	 iaJSz6kExtFjj8NHeMeb2UzfHMVkEPBpQptne819d3au76IdIBsKi/5kpkx4frnSge
	 l2e2MCDXnxJrnFmxpYDHCX4TqUFQpzQ7FEJyyfpyGZWALLw0O1rVgFbxYwJfjRGQxV
	 SaR2wBxX19vVQ==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pci@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261114-monaco_ep-v3-0-7fe227cdfac0@oss.qualcomm.com>
References: <20261114-monaco_ep-v3-0-7fe227cdfac0@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v3 0/6] PCI: qcom-ep: Add PCIe Endpoint
 support for Monaco
Message-Id: <179603125980.22856.6633130298071699280.b4-ty@b4>
Date: Mon, 30 Nov 2026 15:04:19 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ck9uIFNhdCwgMTQgTm92IDIwMjYgMDY6NDM6MDIgKzA1MzAsIEtyaXNobmEgQ2hhaXRhbnlhIENo
dW5kcnUgd3JvdGU6Cj4gVGhpcyBzZXJpZXMgYWRkcyBQQ0llIEVuZHBvaW50IG1vZGUgc3VwcG9y
dCBmb3IgdGhlIE1vbmFjbyAoUUNTODMwMCkKPiBTb0MsIHdoaWNoIGhhcyB0d28gUENJZSBjb250
cm9sbGVycyBjYXBhYmxlIG9mIG9wZXJhdGluZyBhcyBFbmRwb2ludHMuCj4gCj4gLSBQYXRjaCAx
IGRvY3VtZW50cyB0aGUgZGVkaWNhdGVkIDE2IEdUL3MgeDQgUU1QIFBDSWUgUEhZIGNvbXBhdGli
bGUKPiAgIGZvciBRQ1M4MzAwLCBjb3JyZWN0aW5nIGFuIGVhcmxpZXIgZ2FwIHdoZXJlIHRoaXMg
UEhZIHZhcmlhbnQgaGFkIG5vCj4gICBRQ1M4MzAwLXNwZWNpZmljIGNvbXBhdGlibGUgb2YgaXRz
IG93bi4KPiAtIFBhdGNoIDIgZG9jdW1lbnRzIHRoZSBRQ1M4MzAwIGNvbXBhdGlibGUgZm9yIHRo
ZSBQQ0llIEVuZHBvaW50Cj4gICBjb250cm9sbGVyIGJpbmRpbmcsIHdpdGggU0E4Nzc1UCBhcyBp
dHMgZmFsbGJhY2suCj4gLSBQYXRjaCAzIGFkZHMgdGhlIGNvcnJlc3BvbmRpbmcgRW5kcG9pbnQg
UEhZIHJlZ2lzdGVyIGNvbmZpZ3VyYXRpb24KPiAgIHRvIHRoZSBRTVAgUENJZSBQSFkgZHJpdmVy
LCByZXVzaW5nIHRoZSBleGlzdGluZyBTQTg3NzVQIHByb2dyYW1taW5nCj4gICBmb3IgdGhlIDE2
IEdUL3MgeDIgUEhZIGFuZCBhZGRpbmcgYSBuZXcgY29uZmlndXJhdGlvbiBmb3IgdGhlIDE2Cj4g
ICBHVC9zIHg0IFBIWS4KPiAtIFBhdGNoIDQgZml4ZXMgY2xvY2stZW5hYmxlIG9yZGVyaW5nIGlu
IHRoZSBxY29tLWVwIGNvbnRyb2xsZXIgZHJpdmVyOgo+ICAgc29tZSBwbGF0Zm9ybXMgcmVxdWly
ZSB0aGUgaW50ZXJjb25uZWN0IGJhbmR3aWR0aCB2b3RlIHRvIGJlIHNldAo+ICAgYmVmb3JlIGVu
YWJsaW5nIGNsb2Nrcywgb3RoZXJ3aXNlIGNlcnRhaW4gY2xvY2tzIGNhbiBnZXQgc3R1Y2sgb2Zm
Lgo+IC0gUGF0Y2ggNSBmaXhlcyB0aGUgZXhpc3RpbmcgcGNpZTFfcGh5IG5vZGUncyBjb21wYXRp
YmxlIHN0cmluZyB0bwo+ICAgbGlzdCB0aGUgbmV3IFFDUzgzMDAtc3BlY2lmaWMgY29tcGF0aWJs
ZSBmaXJzdCwgYWhlYWQgb2YgdGhlCj4gICBTQTg3NzVQIGZhbGxiYWNrLCBtYXRjaGluZyB0aGUg
b3JkZXIgdXNlZCBlbHNld2hlcmUgaW4gdGhpcyBzZXJpZXMuCj4gLSBQYXRjaCA2IGFkZHMgdGhl
IEVuZHBvaW50IGRldmljZSB0cmVlIG5vZGVzIGZvciBib3RoIE1vbmFjbyBQQ0llCj4gICBjb250
cm9sbGVycywgY292ZXJpbmcgcmVnaXN0ZXIgcmVnaW9ucywgY2xvY2tzLCBpbnRlcnJ1cHRzLAo+
ICAgaW50ZXJjb25uZWN0cywgSU9NTVUgbWFwcGluZ3MsIHJlc2V0cywgcG93ZXIgZG9tYWlucywg
YW5kIFBIWQo+ICAgY29ubmVjdGlvbnMuCj4gCj4gWy4uLl0KCkFwcGxpZWQsIHRoYW5rcyEKClsy
LzZdIGR0LWJpbmRpbmdzOiBQQ0k6IHFjb20tZXA6IEFkZCBRQ1M4MzAwIGNvbXBhdGlibGUKICAg
ICAgY29tbWl0OiBjOGNkYzlmZTM5ZDczMTM4MjQ2YTdiYmJjN2QyMDJlZDk4MDlkOGZlCls0LzZd
IFBDSTogcWNvbS1lcDogU2V0IGluaXRpYWwgaW50ZXJjb25uZWN0IGJhbmR3aWR0aCBiZWZvcmUg
ZW5hYmxpbmcgY2xvY2tzCiAgICAgIGNvbW1pdDogZTZiYzk3M2NlMmIyNzNmMGU0OGExYzczMDA2
ZmRkNjU1MzJkM2I1MAoKQmVzdCByZWdhcmRzLAotLSAK4K6u4K6j4K6/4K614K6j4K+N4K6j4K6p
4K+NIOCumuCupOCuvuCumuCuv+CuteCuruCvjQoKCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlz
dApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
