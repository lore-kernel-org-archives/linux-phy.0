Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A67B7606A33C
	for <linux-phy@archiver.kernel.org>; Mon, 14 Dec 2026 11:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MBJsxgLS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ur13/lcz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GOqx6WdzkHY/Zc7FcIrPPsG9jnpf270Relvc41Y2u4k=; b=MBJsxgLSTqCR7vBt0vpc7DGR3W
	CZlgOjksTzgWtYuynBcf/aWkCVzwFfHERtBCw8YIr3PnmKUAODxTyRCZPn6KIhHgTiVjAIDutp/Ea
	YqVTOLdj1RSUyqfHuGuBR3cuxT2I5h4XgtvQmxVkxn9RYp8aNia8IVCInuxepyclef0GMHIfNCKRU
	TNZ2CWr0/YE/oc5S2eiJcHjEkPLutYGE0N+9LqjVMC+Yc/LOvj1CGbkW0O9VLvT4ouPiZ/hzx2FZl
	AlXfVXntV4D2TPmMV6kuURpKrR1ZzLM20eL2uOhndgho3UeSpYUaaxErbmXZIiPJVcPnt2pkShnWc
	ReUFgWng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd43E-00000007JJt-1ml5;
	Mon, 14 Dec 2026 11:17:04 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd43C-00000007JJV-3nvz
	for linux-phy@lists.infradead.org;
	Mon, 14 Dec 2026 11:17:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 725ED41815;
	Mon, 14 Dec 2026 11:17:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92C0D1F00936;
	Mon, 14 Dec 2026 11:17:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247022;
	bh=HvHoXz6+Smafz2mSC6U2d0GbcLp+ZS1TSWzPUakJBZA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ur13/lczbJeSsAJxEIdWWn+xrsKeyv0leDDRuFch2B0RVR+BVV/VJvVRYzRyKqhph
	 NA/6pftLMC5+M34kdatG4zw5+dZT7kWFCPNOPtiku1UzY/FN3WbjnJpBwszRxu94MZ
	 UdWRdKJ2SZP8aE8+ReAVjE9ZGIQh5kTRmDa6eRzdPpCsKA3PI2CA86oQUOeJucJla3
	 17Hr8AV8kei8+ofExLJ5H/j9aXPw9vugJMb1sIsHHZ6pTzTurNio63Pcq+UJhntAjr
	 id5cYwsw1lDbBC+7y+BQ/ziFNCKB7L1Lgb+44WYiF8ZKTe/SwMFZc/rqxv+eLKFQ2I
	 8A3U5NoD+jvYg==
Message-ID: <sashiko-outbox-268420@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/22] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy:
 document the Camano QMP UFS PHY
To: "Aditya Choudhury" <mail@inferno0230.in>, "Bjorn Andersson" <andersson@kernel.org>, "Konrad
 Dybcio" <konradybcio@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>, "Vinod
 Koul" <vkoul@kernel.org>, "Neil Armstrong" <neil.armstrong@linaro.org>, "Manivannan
 Sadhasivam" <mani@kernel.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Radu Rendec" <radu@rendec.net>, "Will Deacon" <will@kernel.org>, "Robin
 Murphy" <robin.murphy@arm.com>, =?utf-8?b?Sm9lcmcgUm9lZGVsIChBTUQp?= <joro@8bytes.org>, "Jassi
 Brar" <jassisinghbrar@gmail.com>, "Srinivas Kandagatla" <srini@kernel.org>, "Amit
 Kucheria" <amitk@kernel.org>, "Thara Gopinath" <thara.gopinath@gmail.com>, "Rafael
 J. Wysocki" <rafael@kernel.org>, "Daniel Lezcano" <daniel.lezcano@kernel.org>, "Zhang
 Rui" <rui.zhang@intel.com>, "Lukasz Luba" <lukasz.luba@arm.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, "Robert
 Marko" <robimarko@gmail.com>, "Guru Das Srinagesh" <linux@gurudas.dev>, "Viresh
 Kumar" <viresh.kumar@linaro.org>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Wesley
 Cheng" <quic_wcheng@quicinc.com>, "Frank Li" <Frank.Li@kernel.org>, "Bartosz
 Golaszewski" <brgl@kernel.org>, "Krzysztof Kozlowski" <krzk@kernel.org>, "Georgi
 Djakov" <djakov@kernel.org>, "Ulf Hansson" <ulfh@kernel.org>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-crypto@vger.kernel.org, linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, olteanv@gmail.com
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-3-05cf157bf454@inferno0230.in>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-3-05cf157bf454@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 11:17:00 +0000
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IHBoeTog
cWNvbSxzYzgyODB4cC1xbXAtdWZzLXBoeTogdW5zb3J0ZWQgQ2FtYW5vCiAgZmFsbGJhY2sgZW50
cnkKLS0KCmNvbW1pdCBhMDBlZTVmMmZkN2MxNjBhZGY2NmU4ZjUwNWQ5Y2FiNjA4ODQ1NzQyCkF1
dGhvcjogQWRpdHlhIENob3VkaHVyeSA8bWFpbEBpbmZlcm5vMDIzMC5pbj4KCmR0LWJpbmRpbmdz
OiBwaHk6IHFjb20sc2M4MjgweHAtcW1wLXVmcy1waHk6IGRvY3VtZW50IHRoZSBDYW1hbm8gUU1Q
IFVGUyBQSFkKClRoaXMgY29tbWl0IGFkZHMgdGhlIHFjb20sY2FtYW5vLXFtcC11ZnMtcGh5IGNv
bXBhdGlibGUgc3RyaW5nIHRvIHRoZQpxY29tLHNjODI4MHhwLXFtcC11ZnMtcGh5IGJpbmRpbmcg
d2l0aCBxY29tLG1pbG9zLXFtcC11ZnMtcGh5IGFzIGl0cwpmYWxsYmFjay4KCj4gZGlmZiAtLWdp
dCBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9waHkvcWNvbSxzYzgyODB4cC1x
bXAtdWZzLXBoeS55YW1sIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3BoeS9x
Y29tLHNjODI4MHhwLXFtcC11ZnMtcGh5LnlhbWwKPiBpbmRleCAxMDQzNWEwYjUyMzA4Li4yNTA3
MWJmODQ3ODZlIDEwMDY0NAo+IC0tLSBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5n
cy9waHkvcWNvbSxzYzgyODB4cC1xbXAtdWZzLXBoeS55YW1sCj4gKysrIGIvRG9jdW1lbnRhdGlv
bi9kZXZpY2V0cmVlL2JpbmRpbmdzL3BoeS9xY29tLHNjODI4MHhwLXFtcC11ZnMtcGh5LnlhbWwK
PiBAQCAtNDEsNiArNDEsMTAgQEAgcHJvcGVydGllczoKPiAgICAgICAgICAgIC0gZW51bToKPiAg
ICAgICAgICAgICAgICAtIHFjb20sa2FhbmFwYWxpLXFtcC11ZnMtcGh5Cj4gICAgICAgICAgICAt
IGNvbnN0OiBxY29tLHNtODc1MC1xbXAtdWZzLXBoeQo+ICsgICAgICAtIGl0ZW1zOgo+ICsgICAg
ICAgICAgLSBlbnVtOgo+ICsgICAgICAgICAgICAgIC0gcWNvbSxjYW1hbm8tcW1wLXVmcy1waHkK
PiArICAgICAgICAgIC0gY29uc3Q6IHFjb20sbWlsb3MtcW1wLXVmcy1waHkKCltTZXZlcml0eTog
TG93XQpTaG91bGQgdGhpcyBlbnRyeSBiZSBwbGFjZWQgYmV0d2VlbiB0aGUgcWNvbSxoYXdpLXFt
cC11ZnMtcGh5IGFuZApxY29tLHNhODc3NXAtcW1wLXVmcy1waHkgZmFsbGJhY2sgYmxvY2tzPyAg
VGhlIGV4aXN0aW5nIGZhbGxiYWNrIGl0ZW1zCnVuZGVyIGNvbXBhdGlibGUgYXJlIHNvcnRlZCBh
bHBoYWJldGljYWxseSBieSB0aGVpciBjb25zdCBmYWxsYmFjawpjb21wYXRpYmxlLCBhbmQga2Vl
cGluZyB0aGVtIHNvcnRlZCBhdm9pZHMgdW5uZWNlc3NhcnkgbWVyZ2UgY29uZmxpY3RzCmFjcm9z
cyBjb25jdXJyZW50IFNvQyBwYXRjaGVzLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBz
Oi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxNC1zbTc1NTAtc29jLWlkLXYxLXYyLTAt
MDVjZjE1N2JmNDU0QGluZmVybm8wMjMwLmluP3BhcnQ9MwoKLS0gCmxpbnV4LXBoeSBtYWlsaW5n
IGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
