Delivery-date: Wed, 02 Dec 2026 10:24:49 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xYga0-005VHn-1Z
	for lore@lore.pengutronix.de;
	Wed, 02 Dec 2026 10:24:49 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 27398205BD9
	for <lore@pengutronix.de>; Wed, 02 Dec 2026 10:24:48 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=dbC6VU+F;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fk4JktuA;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796203488;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=of3NAw4VXH59tWykMnsagL2f/vKRoX2Jgc0w+1Dx58g=;
	b=LkXb1ZAvKlf0uILV5yiH9EQG+IpTt/e7fvE/pMXvSyE1sFO7XxhUdMtW5M8U/4NzVNzxZ+
	IGvrmEN/OIS1597Iut7/u3blJv0sYZuF+gKnvl7sRiYGmVcNfpYSLGtsJhqvUPei8n+doW
	R9cLhMIzFNniIiag4XpziC07ZjKXEFOwYeFaobeCfxBkPN+MxGapmT1t2JHZE9aUiBso4p
	WAO+N8bQpN2W/lVQsBQ++4PwVz4Vjiw9Zvds65elb1MNomKanPGfrIzgOs+yYEEkTAjYLN
	w4Gx0AOOf76Lh6Oa+yIVym/DVlyCq2MkYaB4e7aKtwLWZEgSBznvnoquzAcS3Q==
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796203488; a=rsa-sha256;
	cv=pass;
	b=Lxovpx3XW9iXCO6bPCDFqwaYTfhJnZEWtlkwqRHU3FGJLFe1wMzEyHrIcUK7G/IrLcEvJZ
	aHknj04UoSSxfZNNORBkegsEgqme6ijbsTUnVZHLo0fF9LpO6lzNVc9xiM9m19MOmKt18w
	xXi1URF/Ae1HSF5ZylYrtE9C10Lk5lUI/aEqosnl8b/f4lpQprUhyRhAQ/vkjkuF1AY/j7
	q2PV7l5eAWFfL7c8G9XMg3/lFsMu22rUZq5AR4hv4nEG51FtyJOHUbPcDPkD5mBGqLvR6u
	p1OEWHln5+BdhkMgVnflhR/bnCRAyUD+Q5Odv80ucCKESzKx+w3YZKQa8sPfwQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=dbC6VU+F;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fk4JktuA;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=of3NAw4VXH59tWykMnsagL2f/vKRoX2Jgc0w+1Dx58g=; b=dbC6VU+FgDMhTo0HpXq8TF0Ij0
	X1ZTZUWN8PuJWuaAbg2Dc+mfQuZ0CCQDVMrsMH3ehPtpVxBqAYh6qVymqw7Jp7Lg5BS/v05Bjk02j
	UeCEihaDNW+lVVqFRlTjIUKvenIpfHKfJAxwc2apwcc8IclJnmEpaTWr+9QErhjaBDbZRQWaZU2VR
	xPvnN1IxmY5+fm5ermL7hrwcG05IKEIl8mS+kFwLiK2336x3VKNFF3LQIt+dXAsY21K+HXFvPjFAq
	RTMSY0dQ6e6KknoDOjRHG0ZJ2wvSYGtfglFuc/WOphk4+kwCxdh5tMfQbN0GoF81OXvVTWnIGjlkr
	vpjPgjew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgYm-0000000AooQ-0bwU;
	Wed, 02 Dec 2026 09:23:32 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgYk-0000000Aonv-09Yv
	for barebox@lists.infradead.org;
	Wed, 02 Dec 2026 09:23:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 40FFA620EB;
	Wed,  2 Dec 2026 09:23:29 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796203408;
	b=MAHejB9VaDgks4hJIlGB2zaduM2So0XnQv/cUghNt7zfO2pkW+a3G5e+S043spi6PiTL
	 eWUCeIxLsa4jlttDaZh5aRDc9g7PWu+BiPZqy7XNn3SzkvWff2YTvCU2c/TzqF8pqcTFG
	 FshchNKR+gYf8s11NrTwvJG/OoPjHSgP/lbFAB+c06fK5nmMcHXwQcf+puHr9LAVWdyfj
	 pTRUSVOUJZOsn9E8RAWkV9EopWJMLJ9oEzRyw2/EBNPdwimniMLJDBM/ZCMzVmCbeOXme
	 SVT6NOdE4EZlpwbqtP7FVRULT84XquLKMst2l/8kdqC+xOUTgwLZ+DYk9UaC6c4V7HQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796203408;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=of3NAw4VXH59tWykMnsagL2f/vKRoX2Jgc0w+1Dx58g=;
	b=b58vH8Xv2xYlEfO67KakRQOUL9z4TraX3+VFudGXLFFNPaQCII29vJCUEQjv46EtRI7u
	 VvWgYv8NfWhHPuHsP6K/s9Kbf7GeEP1GbjP3eeuo1rYL4PaYa8hig0oT+Ek3iErfQF2SA
	 xjETnqYrs5Ya2IKfaZMv7tHtU3M1dTnSPuEwiMGMgzIYTRGwPQiC0NN2RQIdEm9Dn6RBJ
	 FZYyCZfRBEwiSLx3o0/Px3b4SgYqkZzOeVBA/xhXXI1JdQoVSZNGJbTRg5wMOvo4w7J4L
	 lUt8h2B6o/K+zvZL74Vbiw//I7NAW25FPJDyOVBH8w+sY1xnhGOroCNF47ghuxW/wUw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6824E1F00896;
	Wed,  2 Dec 2026 09:23:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203408;
	bh=of3NAw4VXH59tWykMnsagL2f/vKRoX2Jgc0w+1Dx58g=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=fk4JktuAIRzhX4tZxU527EIo+mGEF+ecx6eRQx3qXPuemsurpJZLz1I6bx2zVcvTK
	 QzRzfzQb2fTbRuGe35GtdYyDHiIQ/DD0jZqjD5zIQHmcvpY2EIrCFmdHQ56NGKiHLJ
	 Pkqo2k2ySn/sTsDkvAKP31rhya2RHVHVNCG3RQ0O+zWywf8aI+EBIn1A4huFkzpu76
	 oRthGp1fXcg5W5Eeu0XuCWrksB/M1ULChcZKKwRrgIZd6elltNqRwVPYAxPz14xQW3
	 w8w3b1fv3HhV7Rl2Ih4GXRFnTiWHddFxxtVzqqG0YuGGmDv6DlQlB6OlJVF8lUPCaA
	 +JTkpu+9/gI1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BD8F94F350;
	Wed,  2 Dec 2026 09:23:23 +0000 (UTC)
From: Andrei Lalaev via B4 Relay <devnull+andrei.lalaev.anton-paar.com@kernel.org>
Date: Wed, 02 Dec 2026 10:23:09 +0100
Subject: [PATCH] .gitignore: add generated rust-project.json
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-ignore-rust-analyzer-json-v1-1-cd2e574ca90c@anton-paar.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ6CQAxFr0K6tsnAwjhcxbgYh4olpGNaICDh7
 lbd/OQl/70djJTJoK12UFrYuIhDfaogP5P0hNw5QxOac+2D3EtRQp1twiRp3N6kOFgRjF2kELK
 /4gXcfyk9eP21r7c/23wfKE/fIBzHBy0J01d9AAAA
X-Change-ID: 20261202-ignore-rust-analyzer-json-9d9e00c12098
To: Sascha Hauer <s.hauer@pengutronix.de>, 
 "open list:BAREBOX" <barebox@lists.infradead.org>
Cc: Andrei Lalaev <andrei.lalaev@anton-paar.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796203402; l=658;
 i=andrei.lalaev@anton-paar.com; s=20250820; h=from:subject:message-id;
 bh=YJQmcmnmFTrK7oMHnhEButxeD6ChVNwZFWbQfvZIIGk=;
 b=GlsHhQ5M7No6Bf/0Ru8EGzYdHqxJvU4aMLgBWTKHcvswPnlydM6l7F38UJXfC6PVY1RB7Mk/q
 9LqxA3vVPMIAI/CX9WvOqzqksz6j0ShjsN5QDV7aMIgUP+ZLlhL43uq
X-Developer-Key: i=andrei.lalaev@anton-paar.com; a=ed25519;
 pk=728nZXw7ILalhZmxQ0hPJ77AKRvsdNkq+v6XdryA5fM=
X-Endpoint-Received: by B4 Relay for andrei.lalaev@anton-paar.com/20250820
 with auth_id=496
X-Original-From: Andrei Lalaev <andrei.lalaev@anton-paar.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Reply-To: andrei.lalaev@anton-paar.com
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Spamd-Result: default: False [-14.11 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	ARC_ALLOW(-1.00)[kernel.org:s=arc20260519:i=1];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2607:7c80:54:3::133:from,172.105.4.254:received];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,kernel.org:s=k20260515];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_TLS_LAST(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	FORGED_SENDER(0.00)[devnull@kernel.org,barebox-bounces@lists.infradead.org];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	MIME_TRACE(0.00)[0:+];
	TO_DN_ALL(0.00)[];
	REPLYTO_DOM_NEQ_TO_DOM(0.00)[];
	REPLYTO_DOM_NEQ_FROM_DOM(0.00)[];
	FORGED_SENDER_FORWARDING(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[devnull@kernel.org,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de,andrei.lalaev.anton-paar.com];
	RCVD_COUNT_FIVE(0.00)[5];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	NEURAL_HAM(-0.00)[-1.000];
	DKIM_TRACE(0.00)[lists.infradead.org:+,kernel.org:+];
	RCPT_COUNT_THREE(0.00)[3];
	HAS_REPLYTO(0.00)[andrei.lalaev@anton-paar.com]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 27398205BD9
X-Rspamd-Server: mx1
X-Stat-Signature: 4nt34czis4cibnb3hxf7u71hwhzihhpb

From: Andrei Lalaev <andrei.lalaev@anton-paar.com>

The file is generated by `scripts/generate_rust_analyzer.py` and should
be ignored like `compile_commands.json`.

Signed-off-by: Andrei Lalaev <andrei.lalaev@anton-paar.com>
---
 .gitignore | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.gitignore b/.gitignore
index 0ea132826b..14a1176542 100644
--- a/.gitignore
+++ b/.gitignore
@@ -113,6 +113,7 @@ GTAGS
 /allrandom.config
 /allyes.config
 /compile_commands.json
+/rust-project.json
 
 # coverage data
 default.profdata

---
base-commit: f271286c98c20dd25504f9c3cdf85b56399fddb0
change-id: 20261202-ignore-rust-analyzer-json-9d9e00c12098

Best regards,
--  
Andrei Lalaev




