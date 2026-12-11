Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2357F606A31A
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 08:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AmkIafWl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MOh+Lrol
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=x2nmVkVag+/S+wlB1Bu+ZmnxczLt8qtubs+VJ5T94ic=; b=AmkIafWl6Vf2I1O5oMHeIqtW04
	bbd00VeN/kFotbTxzUB2suvGyZxJo+X1NzMBb4yNMA+dXkGEXWpQDZq3po5swFeO44grsotLNOvhP
	Q6Fi/E51j7JvtgoKsq6hDCC4JbtvGPoU1wwUZISpeLPAk4s5U0KKLhKHjy7RnfTneEC/tP4y9B/it
	9fjvRp7L8XnmcYqw/JOLw8xsgfL7/xlD3BdxBhYjXWqIvZNh+/CBrgRaOArFTr2zBCkFrChg9tVSA
	EH3V9PrQrt6czV8N+d+ZIMoPDPzvyiXoxHG4uE7uXSLhwR5ZPDZjujJqkB+Cr0me2kXWJhlPLQshg
	QGr1hcVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvnl-000000002CE-39mh;
	Fri, 11 Dec 2026 08:16:25 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvnk-000000002C8-0edd
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 08:16:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A138D44ED5;
	Fri, 11 Dec 2026 08:16:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34F3E1F00A07;
	Fri, 11 Dec 2026 08:16:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796976983;
	bh=1fBfI5kjnqdoPjT4xPQb2uHb6KWRopUlOxzHDbyJEAs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MOh+LrolGHeakLH6QgKkHuwkxX/F1e9BCRhyysTVJmrvSZjuqmpGntSVNmB9ZfxOz
	 DrbxZL1gy6M3A+lYuDxlssPmlNRC5o5baV9z+UBJiuM72emTq3Kur54VNpZ70fnmYu
	 lTo0ueYbzkIpWVOohMqRjMuCawomUvPTm/4WgUu10Ke29AsqpX5muabqf/Un/j0HvU
	 nPcZKAkmzUmDwVFxrK2plGvJKIyKpQnj86Qn0jEoh3BCSBD5L8XVxsEwvr/AsdcNsr
	 XjC4idN/dUMLrD9Jir+Cxx0J1UPah5iijTadfrCST6sw3+Y/0p4r/IycqMSr7RKs7T
	 kFELCojKwfMSw==
Message-ID: <sashiko-outbox-262868@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: phy: rockchip: pcie3: add per-port
 internal refclk
To: "Shawn Lin" <shawn.lin@rock-chips.com>
Cc: devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261211080311.4020096-2-shawn.lin@rock-chips.com>
References: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
 <20261211080311.4020096-2-shawn.lin@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 08:16:22 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtMb3ddIGR0LWJpbmRpbmdzOiBwaHk6
IHJvY2tjaGlwOiBpbnRlcm5hbC1yZWZjbGsgcnVsZSBvbWl0cyByZXF1aXJlZAogIHByb3BlcnRp
ZXMKLSBbTG93XSBkdC1iaW5kaW5nczogcGh5OiByb2NrY2hpcDogUkszNTg4IGNsb2NrcyBzY2hl
bWEgYWxsb3dzIHBhcnRpYWwKICByZWZfYWx0IHBhaXJzCi0tCgpjb21taXQgNzk1NjMzMWIzMWY1
ZGJkY2VlYThkNmYwYjdlM2JkZjkwMjZiMTJkNwpBdXRob3I6IFNoYXduIExpbiA8c2hhd24ubGlu
QHJvY2stY2hpcHMuY29tPgoKZHQtYmluZGluZ3M6IHBoeTogcm9ja2NoaXA6IHBjaWUzOiBhZGQg
cGVyLXBvcnQgaW50ZXJuYWwgcmVmY2xrCgpUaGlzIGNvbW1pdCBhZGRzIHRoZSByb2NrY2hpcCxw
b3J0MC11c2UtaW50ZXJuYWwtcmVmY2xrIGFuZApyb2NrY2hpcCxwb3J0MS11c2UtaW50ZXJuYWwt
cmVmY2xrIHByb3BlcnRpZXMgdG8gdGhlIFJvY2tjaGlwIFBDSWUzIFBIWQpiaW5kaW5nIGFuZCBl
eHRlbmRzIHRoZSBSSzM1ODggY2xvY2sgbGlzdCB0byBhbGxvdyB0aGUgZm91ciByZWZfYWx0X2Ns
awpnYXRlIGNsb2NrcyBpbiBhZGRpdGlvbiB0byBwY2xrLgoKPiBkaWZmIC0tZ2l0IGEvRG9jdW1l
bnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3BoeS9yb2NrY2hpcCxwY2llMy1waHkueWFtbCBi
L0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9waHkvcm9ja2NoaXAscGNpZTMtcGh5
LnlhbWwKPiBpbmRleCA1NTQyMTFkMjIwNzdkLi4wMGRiNmRlYmM5NDEzIDEwMDY0NAo+IC0tLSBh
L0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9waHkvcm9ja2NoaXAscGNpZTMtcGh5
LnlhbWwKPiArKysgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvcGh5L3JvY2tj
aGlwLHBjaWUzLXBoeS55YW1sCgpbIC4uLiBdCgo+IEBAIC04OCwyMCArMTA0LDQwIEBAIGFsbE9m
Ogo+ICAgICAgdGhlbjoKPiAgICAgICAgcHJvcGVydGllczoKPiAgICAgICAgICBjbG9ja3M6Cj4g
LSAgICAgICAgICBtYXhJdGVtczogMQo+ICsgICAgICAgICAgbWluSXRlbXM6IDEKPiArICAgICAg
ICAgIG1heEl0ZW1zOiA1Cj4gICAgICAgICAgY2xvY2stbmFtZXM6Cj4gKyAgICAgICAgICBtaW5J
dGVtczogMQo+ICAgICAgICAgICAgaXRlbXM6Cj4gICAgICAgICAgICAgIC0gY29uc3Q6IHBjbGsK
PiArICAgICAgICAgICAgLSBjb25zdDogcGh5MF9yZWZfYWx0X3AKPiArICAgICAgICAgICAgLSBj
b25zdDogcGh5MF9yZWZfYWx0X20KPiArICAgICAgICAgICAgLSBjb25zdDogcGh5MV9yZWZfYWx0
X3AKPiArICAgICAgICAgICAgLSBjb25zdDogcGh5MV9yZWZfYWx0X20KCltTZXZlcml0eTogTG93
XQpEb2VzIHNldHRpbmcgbWluSXRlbXM6IDEgd2l0aCBmaXZlIGl0ZW1zIGFsbG93IG1hbGZvcm1l
ZCBSSzM1ODggY2xvY2sKbGlzdHMgd2l0aCAyLCAzLCBvciA0IGNsb2Nrcz8KCldoZW4gbmVpdGhl
ciBpbnRlcm5hbC1yZWZjbGsgcHJvcGVydHkgaXMgc2V0LCBkdGJzX2NoZWNrIHdpbGwgYWNjZXB0
CnNwbGl0IGRpZmZlcmVudGlhbCBwYWlycyBzdWNoIGFzIHBoeTBfcmVmX2FsdF9wIHdpdGhvdXQg
cGh5MF9yZWZfYWx0X20uClVzaW5nIG9uZU9mIHRvIGFsbG93IGVpdGhlciB0aGUgMS1jbG9jayBz
ZXQgKHBjbGspIG9yIHRoZSBmdWxsIDUtY2xvY2sKc2V0IHdvdWxkIHJlamVjdCBwYXJ0aWFsIHBh
aXJzIHdoaWxlIGtlZXBpbmcgY29tcGF0aWJpbGl0eSB3aXRoIGV4aXN0aW5nClJLMzU4OCBkZXZp
Y2UgdHJlZXMuCgpbIC4uLiBdCgo+ICsgIC0gaWY6Cj4gKyAgICAgIGFueU9mOgo+ICsgICAgICAg
IC0gcmVxdWlyZWQ6Cj4gKyAgICAgICAgICAgIC0gcm9ja2NoaXAscG9ydDAtdXNlLWludGVybmFs
LXJlZmNsawo+ICsgICAgICAgIC0gcmVxdWlyZWQ6Cj4gKyAgICAgICAgICAgIC0gcm9ja2NoaXAs
cG9ydDEtdXNlLWludGVybmFsLXJlZmNsawo+ICsgICAgdGhlbjoKPiArICAgICAgcHJvcGVydGll
czoKPiArICAgICAgICBjbG9ja3M6Cj4gKyAgICAgICAgICBtaW5JdGVtczogNQo+ICsgICAgICAg
IGNsb2NrLW5hbWVzOgo+ICsgICAgICAgICAgbWluSXRlbXM6IDUKCltTZXZlcml0eTogTG93XQpD
YW4gYSBub2RlIHdpdGggcm9ja2NoaXAscG9ydDAtdXNlLWludGVybmFsLXJlZmNsayBvcgpyb2Nr
Y2hpcCxwb3J0MS11c2UtaW50ZXJuYWwtcmVmY2xrIGJ5cGFzcyB0aGVzZSBjb25zdHJhaW50cyBi
eSBvbWl0dGluZwpjbG9ja3Mgb3IgY2xvY2stbmFtZXM/CgpOZWl0aGVyIHByb3BlcnR5IGlzIGlu
IHRoZSB0b3AtbGV2ZWwgcmVxdWlyZWQgbGlzdCwgYW5kIEpTT04gU2NoZW1hIG9ubHkKY2hlY2tz
IGNvbnN0cmFpbnRzIHVuZGVyIHByb3BlcnRpZXMgd2hlbiB0aGUga2V5IGlzIHByZXNlbnQuICBB
IG5vZGUKd2l0aG91dCBjbG9ja3MgdGhlcmVmb3JlIHBhc3NlcyB2YWxpZGF0aW9uIGV2ZW4gdGhv
dWdoCnJvY2tjaGlwX3AzcGh5X3Byb2JlKCkgZmFpbHMgd2l0aCAtRU5PREVWLgoKT21pdHRpbmcg
cm9ja2NoaXAscngtY29tbW9uLXJlZmNsay1tb2RlIGFsc28gcGFzc2VzIHZhbGlkYXRpb24sIGV2
ZW4KdGhvdWdoIHJvY2tjaGlwX3AzcGh5X3Byb2JlKCkgZGVmYXVsdHMgYWxsIGxhbmVzIHRvIFJY
IGNvbW1vbiByZWZlcmVuY2UKY2xvY2sgbW9kZS4gIEFkZGluZyBhIHJlcXVpcmVkIGxpc3Qgd2l0
aCBjbG9ja3MsIGNsb2NrLW5hbWVzLCBhbmQKcm9ja2NoaXAscngtY29tbW9uLXJlZmNsay1tb2Rl
IHVuZGVyIHRoZW4gd291bGQgZW5mb3JjZSBhbGwgdGhyZWUuCgotLSAKU2FzaGlrbyBBSSByZXZp
ZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjExMDgwMzExLjQwMjAw
OTYtMS1zaGF3bi5saW5Acm9jay1jaGlwcy5jb20/cGFydD0xCgotLSAKbGludXgtcGh5IG1haWxp
bmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
