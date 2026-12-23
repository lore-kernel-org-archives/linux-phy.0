Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA3F606A687
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 17:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jCDRcaOw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPiXnnVy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j0ySaj2/jA/deStqXxIZwYcWUtxJsznOQAolm6MKbKo=; b=jCDRcaOwYPU8crlS8YIrgJV+Pa
	NhMAGIUkEg46hI/dwHSCJ476emTwBiB/BUe8TyQYkakJ5oFzoNEN9cZOqKaYdJUgGX0UFsOeNQZwT
	giiuCDq/kghXQeIDQqHyyYXnDpe2E2Ad7BWD1L5h4qlX2EePf4MlTk1ppJW6xWkitYZiuXP5AxM2i
	6DsX40yjNd9aI3sVG1IqE+GbkcPn/MpGS9ldUTLlMm03wB9BMqpj2e5Gmvnd5jyCVmEMXFv0H2kQz
	pKXSXn0dAv8dBqoXEATafE1w4gHxVIjWCXkFKsWT05/ghBwI5XqqBSojsBHH8JE9e8IIhpZ8Z0zmD
	Q6OKWx9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPjt-0000000Ds5I-0tCN;
	Wed, 23 Dec 2026 17:02:57 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPjs-0000000Ds5A-06V3
	for linux-phy@lists.infradead.org;
	Wed, 23 Dec 2026 17:02:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 28785601CF;
	Wed, 23 Dec 2026 17:02:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99EAD1F000D9;
	Wed, 23 Dec 2026 17:02:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045374;
	bh=PNs78EDOeeu3czS/RSNtzm4G7cDP9dYF4v8tBYPC11o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mPiXnnVysrwHTf/o8pFB+XM8rc3oeHx4zFnwWi4+2qcT+ceME/wGKaHiAdZmJkba2
	 aNtoTgvGiNfYJ5s3FZfzv/VJgH3jO12SZjhFe6CtAgrOBMyOkpHvhL6wMXz1gpUBoD
	 slA5+B/J3N7t0y2Ljih1N9lid1qi8CSFyZhYTpOFs1i0W2Qinv/sIRi+iQAVTdA/R/
	 5tFyVt9QWchGuaI0nU44QD4o9QU6v+JP0rEeY4YwefIDAB4IOoaqju6zHgr+wATehB
	 2XuOI7tf//f3m32eaFqErhi4jQsMopxjX1YpeFu9A1Ps0q5aq+rR8jbcEjsZiMccjW
	 Rtt8XsDdTRSfg==
Date: Wed, 23 Dec 2026 22:32:47 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
	Val Packett <val@packett.cool>, linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] phy: qcom: qmp-combo: Don't disable the pipe clock on
 USB power on failure
Message-ID: <ayv-sbztQB0dxt6Z@debian>
References: <20261209-phy-qcom-qmp-combo-pipe-clk-imbalance-v1-1-781dd2c7a772@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209-phy-qcom-qmp-combo-pipe-clk-imbalance-v1-1-781dd2c7a772@oss.qualcomm.com>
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMDksIDIwMjYgYXQgMTI6NTY6MjJQTSArMDIwMCwgQWJlbCBWZXNhIHdyb3Rl
Ogo+IFNpbmNlIHRoZSBwaXBlIGNsb2NrIGdvdCBtb3ZlZCB0byBxbXBfY29tYm9fY29tX2luaXQo
KSBhbmQKPiBxbXBfY29tYm9fY29tX2V4aXQoKSwgcW1wX2NvbWJvX3VzYl9wb3dlcl9vbigpIG5v
IGxvbmdlciBlbmFibGVzIGl0LCBidXQKPiBpdHMgZXJyb3IgcGF0aCBzdGlsbCBkaXNhYmxlcyBp
dC4KPiAKPiBTbyB3aGVuIHRoZSBQQ1MgZG9lcyBub3QgY29tZSB1cCwgdGhlIHBpcGUgY2xvY2sg
Z2V0cyBkaXNhYmxlZCB0aGVyZSBhbmQKPiB0aGVuIG9uY2UgbW9yZSBieSB0aGUgZm9sbG93aW5n
IHFtcF9jb21ib19jb21fZXhpdCgpLCBlaXRoZXIgZnJvbSB0aGUKPiBjYWxsZXIncyBlcnJvciBw
YXRoIGluIHFtcF9jb21ib191c2JfaW5pdCgpIG9yIHFtcF9jb21ib191c2I0X2luaXQoKSwgb3IK
PiBmcm9tIHRoZSBuZXh0IGZvcmNlZCBxbXBfY29tYm9fY29tX2V4aXQoKSBvbiBhIG1vZGUgb3Ig
b3JpZW50YXRpb24KPiBzd2l0Y2gsIHdoaWNoIHRyaWdnZXJzOgo+IAo+ICAgZ2NjX3VzYjNfc2Vj
X3BoeV9waXBlX2NsayBhbHJlYWR5IGRpc2FibGVkCj4gICBXQVJOSU5HOiBkcml2ZXJzL2Nsay9j
bGsuYzoxMjU5IGF0IGNsa19jb3JlX2Rpc2FibGUrMHhhMC8weGIwCj4gICAuLi4KPiAgIGdjY191
c2IzX3NlY19waHlfcGlwZV9jbGsgYWxyZWFkeSB1bnByZXBhcmVkCj4gICBXQVJOSU5HOiBkcml2
ZXJzL2Nsay9jbGsuYzoxMTE4IGF0IGNsa19jb3JlX3VucHJlcGFyZSsweGU0LzB4MTEwCj4gCj4g
TGVhdmUgdGhlIHBpcGUgY2xvY2sgdG8gcW1wX2NvbWJvX2NvbV9leGl0KCkuCj4gCj4gRml4ZXM6
IGY1NDY5MTJiY2FjNiAoInBoeTogcWNvbTogcW1wLWNvbWJvOiBNb3ZlIHBpcGVfY2xrIG9uL29m
ZiB0byBjb21tb24iKQo+IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnCj4gU2lnbmVkLW9mZi1i
eTogQWJlbCBWZXNhIDxhYmVsLnZlc2FAb3NzLnF1YWxjb21tLmNvbT4KClJldmlld2VkLWJ5OiBN
YW5pdmFubmFuIFNhZGhhc2l2YW0gPG1hbml2YW5uYW4uc2FkaGFzaXZhbUBvc3MucXVhbGNvbW0u
Y29tPgoKLSBNYW5pCgotLSAK4K6u4K6j4K6/4K614K6j4K+N4K6j4K6p4K+NIOCumuCupOCuvuCu
muCuv+CuteCuruCvjQoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3Rz
LmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtcGh5Cg==
