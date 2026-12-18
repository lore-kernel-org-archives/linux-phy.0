Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B677E606A333
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 12:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oe3e9AMp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DWIQuRoz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SrdjxTsImd4iyednGA+3f15iUl2wWsTneRQ0WNYK17Y=; b=oe3e9AMpp664SOhJwVkIV1mjrM
	3ya1IY8DwoXOVs8tWn8zBL9YVVp7UGP4ZIZ1zTqsw/cNTqbvwEI/fxOckk5Q9Tfkne53sFTxWuKjn
	eLhJktkFM2ReAmdPT907Al3omfcv6HMlvU+F+Nvoj1ldb0YVdpMmFhgB+XZcSn8EgaUJKI3uuRs5T
	EoOBQ7hKpNxhFJ/OQ2lVvGvHn3xiexLWXg6SSZa2RciuHEPGUpWvMUkHTO3sIIfAqDddfjxVi8/VM
	dgaoR2yNYPYMxu2p2K0nSz/C1NyuKujQej6sEOqHI5nHpCX0NSrmcoSDGA8YQhTl88VO1eJgfuqjq
	gUwvfsRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXAE-00000002QNQ-263t;
	Fri, 18 Dec 2026 12:34:22 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXAC-00000002QNF-31vj
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 12:34:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E2CF0621FF;
	Fri, 18 Dec 2026 12:34:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F01961F000D9;
	Fri, 18 Dec 2026 12:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797597259;
	bh=N6OaQBNsrwT6rSjf3180qgRtULAuHhfeNS3GVJFtDwA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DWIQuRozn2blycLlomMIAGYJkd53tALuY655P2TqZ5fy8e+f1sdowaQFAQvJp3TyL
	 ritQnL/TgAshugQWlvmmaJ3qmZ/n8XLaiYeMuoAUYPS9X5PqA4uBi1T2hVZo42NGFG
	 z3s7e4VXqpuIcxx0wmOpTu9r2WMn/Sq3NZia+jEZROpEL6ueDRr3AR1cbCYDCil9Ux
	 0+88lNzmSp4eck5pkbYAR70P0CJ6NrYRIp0yzZub2Jc0BClbR682Vc/P3eh5RCW67D
	 e/VsvrKD/u+W8nMzz3nTO8NN6nkrKT7IkhtTIhzkwWFIxTvHflrYpMqg1CMtV/Uvgu
	 iW8k1GbjQmgdg==
Message-ID: <sashiko-outbox-277637@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 15/23] dt-bindings: usb: qcom,snps-dwc3: Add Camano
 compatible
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
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-15-33971f121835@inferno0230.in>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-15-33971f121835@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:34:17 +0000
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IHVzYjog
b3Zlci1wZXJtaXNzaXZlIGludGVycnVwdCBjb25zdHJhaW50IGZvcgogIHFjb20sY2FtYW5vLWR3
YzMKLS0KCmNvbW1pdCBhNDg0ZTQ3OTA3ODQ5Y2E1NzA4NDNjNDU3YTUyMjRkMWEwNGQ5YzIzCkF1
dGhvcjogQWRpdHlhIENob3VkaHVyeSA8bWFpbEBpbmZlcm5vMDIzMC5pbj4KCmR0LWJpbmRpbmdz
OiB1c2I6IHFjb20sc25wcy1kd2MzOiBBZGQgQ2FtYW5vIGNvbXBhdGlibGUKClRoaXMgY29tbWl0
IGFkZHMgdGhlIHFjb20sY2FtYW5vLWR3YzMgY29tcGF0aWJsZSBzdHJpbmcgdG8gdGhlIFF1YWxj
b21tClN1cGVyU3BlZWQgRFdDMyBVU0IgY29udHJvbGxlciBiaW5kaW5nLCBwbGFjaW5nIGl0IGlu
IHRoZSA2LWNsb2NrIGdyb3VwCmFuZCBpbiB0aGUgc2hhcmVkIGludGVycnVwdCBjb25zdHJhaW50
IGJsb2NrIHdpdGggcWNvbSxtaWxvcy1kd2MzLgoKPiBkaWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlv
bi9kZXZpY2V0cmVlL2JpbmRpbmdzL3VzYi9xY29tLHNucHMtZHdjMy55YW1sIGIvRG9jdW1lbnRh
dGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3VzYi9xY29tLHNucHMtZHdjMy55YW1sCj4gaW5kZXgg
ZGNjNjA1NjJjNTg1NC4uYTEyZWJhOTAwODk1NyAxMDA2NDQKPiAtLS0gYS9Eb2N1bWVudGF0aW9u
L2RldmljZXRyZWUvYmluZGluZ3MvdXNiL3Fjb20sc25wcy1kd2MzLnlhbWwKPiArKysgYi9Eb2N1
bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdXNiL3Fjb20sc25wcy1kd2MzLnlhbWwKClsg
Li4uIF0KCj4gQEAgLTU1MCw2ICs1NTIsNyBAQCBhbGxPZjoKPiAgICAgICAgICBjb21wYXRpYmxl
Ogo+ICAgICAgICAgICAgY29udGFpbnM6Cj4gICAgICAgICAgICAgIGVudW06Cj4gKyAgICAgICAg
ICAgICAgLSBxY29tLGNhbWFuby1kd2MzCj4gICAgICAgICAgICAgICAgLSBxY29tLGdseW11ci1k
d2MzCj4gICAgICAgICAgICAgICAgLSBxY29tLG1pbG9zLWR3YzMKPiAgICAgICAgICAgICAgICAt
IHFjb20seDFlODAxMDAtZHdjMwoKW1NldmVyaXR5OiBMb3ddCkFzIHJlcG9ydGVkIGJ5IEtyenlz
enRvZiBLb3psb3dza2kgb24gdjIgWzFdLCBpcyB0aGlzIGludGVycnVwdCBjb25zdHJhaW50CmJs
b2NrIHRvbyBwZXJtaXNzaXZlIGZvciBxY29tLGNhbWFuby1kd2MzPwoKVGhpcyBhbGxPZiBibG9j
ayBzZXRzIGludGVycnVwdHMgdG8gbWluSXRlbXMgNCAvIG1heEl0ZW1zIDUgYW5kIGFsbG93cwpo
c19waHlfaXJxIG9yIHNzX3BoeV9pcnEgYXMgdGhlIGZpZnRoIGludGVycnVwdC1uYW1lcyBlbnRy
eSwgd2hlcmVhcwpDYW1hbm8gaGFzIGEgc2luZ2xlIFN1cGVyU3BlZWQgY29udHJvbGxlciB3aXRo
IGFsbCBmaXZlIGludGVycnVwdHMgYW5kIG5vCmhzX3BoeV9pcnEuICBBcyB3cml0dGVuLCBkdGJz
X2NoZWNrIHdvdWxkIGFjY2VwdCBDYW1hbm8gZGV2aWNlIHRyZWVzIHRoYXQKb21pdCBzc19waHlf
aXJxIG9yIHNwZWNpZnkgaHNfcGh5X2lycSBpbnN0ZWFkLgoKU2hvdWxkIHFjb20sY2FtYW5vLWR3
YzMgaGF2ZSBhIHN0cmljdCA1LWludGVycnVwdCBjb25kaXRpb25hbCB3aXRoCm1pbkl0ZW1zIDUs
IG1heEl0ZW1zIDUsIGFuZCBjb25zdCBzc19waHlfaXJxIGFzIHRoZSBmaWZ0aCBpbnRlcnJ1cHQg
bmFtZT8KClsxXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9yLzIwMjYxMjE4LWNvYnJhLW9mLXRo
ZXJhcGV1dGljLWNoaXZhbHJ5LTUxZDcxZUBxdW9sbAoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3
IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxOC1zbTc1NTAtc29jLWlkLXYx
LXYzLTAtMzM5NzFmMTIxODM1QGluZmVybm8wMjMwLmluP3BhcnQ9MTUKCi0tIApsaW51eC1waHkg
bWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
